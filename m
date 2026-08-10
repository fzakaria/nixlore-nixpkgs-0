From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskbloom: init at 0.1.0
Date: Mon, 10 Aug 2026 12:10:01 +0000
Message-ID: <550667.rc3749327021@nixpkgs.nixlore.dev>
In-Reply-To: <550667.patch.d4fae58df13d@nixpkgs.nixlore.dev>
References: <550667@nixpkgs.nixlore.dev> <550667.patch.d4fae58df13d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550667#discussion_r3749327021
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diskbloom/package.nix b/pkgs/by-name/di/diskbloom/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "Zingzy";
> +    repo = "diskbloom";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-199HhM20SPKN0swBetHXMdlf4l/FiUEdv/gttMQr39g=";
> +  };
> +
> +  vendorHash = "sha256-gmq3rSjH+zyWG08l2xjNPiGpiEVB1r0xaoZySzrCGGo=";
> +

```suggestion
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  versionCheckHook,
}:
buildGoModule (finalAttrs: {
  pname = "diskbloom";
  version = "0.1.0";

  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "Zingzy";
    repo = "diskbloom";
    tag = "v${finalAttrs.version}";
    hash = "sha256-199HhM20SPKN0swBetHXMdlf4l/FiUEdv/gttMQr39g=";
  };

  vendorHash = "sha256-gmq3rSjH+zyWG08l2xjNPiGpiEVB1r0xaoZySzrCGGo=";
  
  ldflags = [
    "-s"
    "-w"
    "-X main.version=${finalAttrs.version}"
  ];

  doInstallCheck = true;
  nativeInstallCheckInputs = [
    versionCheckHook
  ];

```
