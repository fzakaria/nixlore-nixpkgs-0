From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Mon, 26 Jan 2026 13:37:01 +0000
Message-ID: <454213.rc2727637548@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.fe8255d90ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2727637548
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,

```suggestion
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  simpleMode ? true,
```

It'd be nice to have a control here for `simpleMode` instead of overriding the env variable directly. I also think it should be enabled by default.

Then in the derivation do:

```nix
  env.SIMPLE_MODE = lib.boolToString simpleMode;
```
