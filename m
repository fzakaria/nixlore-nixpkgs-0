From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] top-level/by-name-overlay: don't set _internalCallByNamePackageFile attr
Date: Tue, 03 Nov 2026 16:54:37 +0000
Message-ID: <546052.rc4457835000@nixpkgs.nixlore.dev>
In-Reply-To: <546052.rc4457758798@nixpkgs.nixlore.dev>
References: <546052@nixpkgs.nixlore.dev> <546052.rc4457758798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546052#discussion_r4457835000
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -34,25 +38,23 @@ let
> [...]
> -  # It achieves that with an overlay that modifies both `callPackage` and this attribute to signal whether `callPackage` is used
> -  # and whether it's defined by this file here or `all-packages.nix`.
> -  # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
> -  # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
> -  _internalCallByNamePackageFile = flip self.callPackage { };
> -}
> -// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
> +super: mapAttrs (_attrName: flippedCallPackage) packageFiles

No, we need to keep the `mapAttrs`. Calling `callPackage` directly works, but in my testing, every eval gets slower.

I measured `(import ./. { }).hello.drvPath` eval, on Nix 2.35.3, 5 runs each with hyperfine:

| variant | `gc.totalBytes` | median CPU |
|---|---:|---:|
| what's currently committed - shared `packageFiles` + `mapAttrs` | 40.0 MB | 0.152 s |
| shared name/path list, `callPackage` while building each set | 60.9 MB (+52%) | 0.187 s (+23%) |
| everything inside `self` | 59.9 MB (+50%) | 0.230 s (+51%) |

Even a `hello` eval builds about nine package sets, one per stdenv bootstrap stage plus the final one. The by-name overlay is applied to each.

With `mapAttrs`, the expensive part -- reading 761 shard directories and building 22,208 paths -- happens once, outside `self:`, and every set shares it. Each set then pays only for one lazy `mapAttrs`. That allocates about 48 bytes per package and calls nothing until a package is actually used.

On the other hand, calling `callPackage` while building each set means that every set needs a builtin like `listToAttrs`. That builtin creates a `{ name, value }` pair, a thunk and a function call for all 22k packages up front, nine times over.

Finally, moving everything inside `self` also re-reads every directory for each set, so the CPU usage spikes.

If there were just a single package set, the all-in-`self` version *is* slightly cheaper than the one here, because it skips `mapAttrs` altogether... but a real Nixpkgs eval never has just one set.

I'd be happy to be shown another way, though -- lord knows you've got some perf wins by thinking cleverly, @llakala :-)
