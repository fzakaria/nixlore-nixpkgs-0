From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.ghostel: teach updateScript to update vendored zig deps
Date: Thu, 23 Jul 2026 02:50:05 +0000
Message-ID: <544551.rc3635235778@nixpkgs.nixlore.dev>
In-Reply-To: <544551.rc3634734569@nixpkgs.nixlore.dev>
References: <544551@nixpkgs.nixlore.dev> <544551.rc3634734569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544551#discussion_r3635235778
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -12,66 +12,84 @@
> [...]
> -  });
> -
> -  libExt = stdenv.hostPlatform.extensions.sharedLibrary;
> -in
> -melpaBuild {
> -  inherit pname version src;
> +  # this can be put into mkModule, but we put it here to ease user overrideAttrs
> +  zigDeps = zig.fetchDeps {

> Can it be updated by nix-update as well?

Yes.  For each commit, the updateScript is tested.

---

I know in-tree updaters, but I have only skimmed through nix-update's source code, so take my words about nix-update with a grain of salt.

> Is it a magic that nix-update detect all hashes for the top level attributes like a fetcher?

nix-update knows [a few attribute names][1] (this link is also in the commit message of my second commit) that are likely vendored deps.  It only updates hash for each of them.

In addition, `--custom-dep` flag of nix-update can be used to specify attribute names of vendored deps that nix-update does not know.  (This is the approach used by the first commit.)

No magic is involved here.  Maybe my [PR][2] teaching in-tree updaters how to update hashes of vendored deps helps understanding a bit?

[2]: https://github.com/NixOS/nixpkgs/pull/544413

[1]: https://github.com/Mic92/nix-update/blob/cf68051e7b7e08de6c707484cdcd1a53feb48e05/nix_update/dependency_hashes.py#L230

> why cannot it detect passthru.module.zigDeps?

I guess nix-update only checks attributes of the to-be-updated package, but not recursively.  For example, it can check things like `.module`, `.deps` and `.zigDeps`, but it won't check `.module.zigDeps`.
