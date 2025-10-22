From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Wed, 22 Oct 2025 12:02:13 +0000
Message-ID: <454148.rc2451853253@nixpkgs.nixlore.dev>
In-Reply-To: <454148.rc2449882538@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev> <454148.rc2449882538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#discussion_r2451853253
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -55,4 +51,4 @@ self: super:
>    # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
>    _internalCallByNamePackageFile = file: self.callPackage file { };
>  }
> -// mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
> +// mapAttrs (name: self._internalCallByNamePackageFile) (builtins.deepSeq packageFiles packageFiles)

Before this PR:

```
Benchmark 1: nix-instantiate --eval -A hello .
  Time (mean ± σ):     195.6 ms ±   6.9 ms    [User: 119.8 ms, System: 73.6 ms]
  Range (min … max):   182.1 ms … 211.9 ms    100 runs
```

With this PR before the comment:

```
Benchmark 1: nix-instantiate --eval -A hello .
  Time (mean ± σ):     223.0 ms ±   6.4 ms    [User: 147.7 ms, System: 73.0 ms]
  Range (min … max):   211.3 ms … 247.4 ms    100 runs
```

With the proposed change:

```
Benchmark 1: nix-instantiate --eval -A hello .
  Time (mean ± σ):     208.1 ms ±   5.4 ms    [User: 131.7 ms, System: 74.3 ms]
  Range (min … max):   195.5 ms … 231.3 ms    100 runs
```

So that's a lot better for the single package. Let's see what CI says in a few minutes.
