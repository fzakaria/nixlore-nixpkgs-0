From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Wed, 19 Aug 2026 09:43:31 +0000
Message-ID: <504200.rc3811851145@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3811851145
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,809 @@
> [...]
> +    nameValuePair key (map (it: { "${keyName}" = it.name; } // it.value) (attrsToList value));
> +  renameOptions =
> +    parent:
> +    lib.mapAttrs' (
> +      name: value: lib.nameValuePair (lib.strings.toCamelCase "${parent}_${name}") value
> +    ) cfg.settings."${parent}";
> +
> +  brandingModule = {

This brandingModule is pretty complex and might need more maintenance if options get added
