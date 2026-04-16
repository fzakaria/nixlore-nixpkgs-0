From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Thu, 16 Apr 2026 22:52:56 +0000
Message-ID: <504200.rc3096838374@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3096838374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,377 @@
> [...]
> +        LOGIN_PRIVACY_POLICY_URL = cfg.branding.login.privacy_policy_url;
> +        LOGIN_WEBSITE_URL = cfg.branding.login.website_url;
> +      }
> +      // (lib.attrsets.optionalAttrs cfg.stalwart.features {
> +        STALWART_FEATURES = "true";
> +        STALWART_API_URL = cfg.stalwart.api_url;
> +      })
> +      // (lib.attrsets.optionalAttrs cfg.oauth.enabled {

The () around the optionalAttrs are not required.
```suggestion
      // lib.optionalAttrs cfg.stalwart.features {
        STALWART_FEATURES = "true";
        STALWART_API_URL = cfg.stalwart.api_url;
      }
      // lib.optionalAttrs cfg.oauth.enabled {
```
