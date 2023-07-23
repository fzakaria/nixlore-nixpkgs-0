From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sun, 23 Jul 2023 22:21:46 +0000
Message-ID: <238557.rc1271567828@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1271567828
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -159,6 +160,33 @@ in
> [...]
> +        nixosVersion = config.system.nixos.version;
> +      } // optionalAttrs (config.system.nixos.codeName != null) {
> +        nixosCodeName = config.system.nixos.codeName;
> +      } // optionalAttrs (config.system.nixos.revision != null) {
> +        nixpkgsRevision = config.system.nixos.revision;
> +      } // optionalAttrs (config.system.configurationRevision != null) {
> +        configurationRevision = config.system.configurationRevision;
> +      };

Needs a `defaultText = lib.literalExample '' ... '';` for the manual.
