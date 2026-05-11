From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 20:33:09 +0000
Message-ID: <519117.rc3221964821@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.790b03919754@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.790b03919754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3221964821
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -10,11 +10,18 @@ let
> [...]
>  {
>    options = {
>      programs.gpu-screen-recorder = {
>        package = lib.mkPackageOption pkgs "gpu-screen-recorder" { };
> +      uiPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-ui" { };
> +      notifPackage = lib.mkPackageOption pkgs "gpu-screen-recorder-notification" { };
>  
>        enable = lib.mkOption {

We should probably make this a [`lib.mkEnableOption`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.options.mkEnableOption).
