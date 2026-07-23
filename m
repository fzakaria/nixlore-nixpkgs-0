From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.ghostel: teach updateScript to update vendored zig deps
Date: Thu, 23 Jul 2026 00:04:41 +0000
Message-ID: <544551.rc3634734569@nixpkgs.nixlore.dev>
In-Reply-To: <544551.patch.99800dd6b595@nixpkgs.nixlore.dev>
References: <544551@nixpkgs.nixlore.dev> <544551.patch.99800dd6b595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544551#discussion_r3634734569
X-GitHub-Login: Vonfry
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

In the first commit, it is in passthru and moved here in newest one. Can it be updated by nix-update as well? Is it a magic that nix-update detect all hashes for the top level attributes like a fetcher? But why cannot it detect `passthru.module.zigDeps`?
