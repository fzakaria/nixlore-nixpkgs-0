From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 19 Jan 2026 10:21:54 +0000
Message-ID: <479322.rc2704138414@nixpkgs.nixlore.dev>
In-Reply-To: <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.patch.5500570e9fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2704138414
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
> @@ -29,13 +30,13 @@
> [...]
> +  # test based on stage0 to minimize rebuilds
>    make-symlinks-relative =
>      (derivation {
>        name = "test-make-symlinks-relative";
>        system = stdenv.system;
> -      builder = "${bootstrapTools}/bin/bash";
> -      initialPath = "${bootstrapTools}";
> +      builder = "${initialBash}/bin/bash";

```suggestion
      builder = lib.getExe initialBash;
```
