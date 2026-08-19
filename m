From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Wed, 19 Aug 2026 09:42:20 +0000
Message-ID: <504200.rc3811843815@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3811843815
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,809 @@
> [...]
> +          pkgs.linkFarm "bulwark-admin-config-dir" (
> +            {
> +              "config.json" = format.generate "config.json" (
> +                lib.mapAttrs'
> +                  (
> +                    name: value:
> +                    if name == "jmapServers" then
> +                      flattenAttrSet name "id" value

Not sure why flattenAttrSet is needed
