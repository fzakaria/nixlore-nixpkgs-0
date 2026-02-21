From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Sat, 21 Feb 2026 17:09:30 +0000
Message-ID: <484169.rc2836368751@nixpkgs.nixlore.dev>
In-Reply-To: <484169.patch.d22cd44de744@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.patch.d22cd44de744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2836368751
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nixosTests,
> +  simpleMode ? true,
> +}:
> +buildNpmPackage (finalAttrs: {
> +  version = "1.11.2";
> +  pname = "bentopdf";

It is common to put the `pname` first.

```suggestion
  pname = "bentopdf";
  # We intentionally don't update the version, due to:
  # https://github.com/NixOS/nixpkgs/issues/484067
  # nixpkgs-update: no auto update
  version = "1.11.2";
```
