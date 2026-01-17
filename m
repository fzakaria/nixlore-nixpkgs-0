From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 16:46:46 +0000
Message-ID: <446307.rc2701273037@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701273037
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +            in
> +            !usesHub || (usesHub && onlineApiCredentialsAreSet);
> +
> +          message = "`config.services.crowdsec.settings.general.api.server.online_client.credentials_path` needs to be set.";
> +        }
> +      ];
> +
> +      services.crowdsec.settings.general = rec {

Instead of manually specifying defaults and then tyring to keep track of them when the new version of crowdsec drops, maybe we can use `lib.importJSON` to: 
1) load defaults from files provided by the package (`share/crowdsec/config/**.yaml`),
2) then `lib.recursiveUpdate` them to Nixpkgs-specific modifications,
3) and then do that again for any user-provided changes.

For example: https://github.com/NixOS/nixpkgs/blob/60eb004cf86e0618c587162954278d6866cfa50f/nixos/modules/services/network-filesystems/kubo.nix#L13-L35
