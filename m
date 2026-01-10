From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Sat, 10 Jan 2026 14:51:24 +0000
Message-ID: <474935.rc2678728786@nixpkgs.nixlore.dev>
In-Reply-To: <474935.rc2650169920@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev> <474935.rc2650169920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#discussion_r2678728786
X-GitHub-Login: Aleksanaa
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

1. It requires SUID bit on Intel which cannot exist in Nix store thus you cannot achieve this by adding a package.
2. I don't know what other situations would require it, this is where I say you should do your research.
3. This does not apply to AMD users. AMD users only need to install `btop-rocm` and then, it works, no other settings are required. And your method doesn't work for them either. In accordance with the principle of least privilege and to avoid confusing users, you should remind users of its scope.
