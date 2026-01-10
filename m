From: "mytagssma" <mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Sat, 10 Jan 2026 04:26:12 +0000
Message-ID: <474935.rc2678308985@nixpkgs.nixlore.dev>
In-Reply-To: <474935.rc2650169920@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev> <474935.rc2650169920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#discussion_r2678308985
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let
> +  cfg = config.programs.btop;
> +in
> +{
> +  options = {
> +    programs.btop = {
> +      enable = lib.mkEnableOption "a setcap wrapper for btop";

@Aleksanaa can you check now , minor change .
I also thought it would be better if it auto selected the package based on GPU , but i don't know how . I could use `cudaSupport` and `rocmSupport` variables and decide based on them , it requires multiple if conditions . Or i could filter out `lspci` outputs and then decide on btop variant, but that like a over complicated hack. And i didn't find anyone using such methods.
