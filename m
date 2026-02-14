From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ev-cmd: init at 1.0.1
Date: Sat, 14 Feb 2026 20:14:49 +0000
Message-ID: <486822.rc2807873849@nixpkgs.nixlore.dev>
In-Reply-To: <486822.patch.cce4789f2ee8@nixpkgs.nixlore.dev>
References: <486822@nixpkgs.nixlore.dev> <486822.patch.cce4789f2ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486822#discussion_r2807873849
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/ev-cmd/package.nix b/pkgs/by-name/ev/ev-cmd/package.nix
> @@ -0,0 +1,29 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Use finalAttrs instead of rec:
```nix
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "ev-cmd";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "danhab99";
    repo = "ev-cmd";
    tag = "${finalAttrs.version}";
    hash = "sha256-ndOr7Te/HjadEVSH9gAZYB6rzm7csdp74RjytdoQZ/c=";
  };

  # ...
})
