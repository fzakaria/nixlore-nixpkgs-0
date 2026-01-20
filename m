From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yggdrasil: ensure freeformType attrs are resolved
Date: Tue, 20 Jan 2026 17:04:54 +0000
Message-ID: <478484.rc2709271483@nixpkgs.nixlore.dev>
In-Reply-To: <478484.rc2708025387@nixpkgs.nixlore.dev>
References: <478484@nixpkgs.nixlore.dev> <478484.rc2708025387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478484#discussion_r2709271483
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -69,7 +69,7 @@ in
>  
>        settings = mkOption {
>          type = submodule {
> -          freeformType = attrs;
> +          freeformType = (pkgs.formats.json { }).type;

Ah thanks, good catch
