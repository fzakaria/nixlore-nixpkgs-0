From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: add service
Date: Wed, 19 Aug 2026 17:10:44 +0000
Message-ID: <446117.rc3815142479@nixpkgs.nixlore.dev>
In-Reply-To: <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev> <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117#discussion_r3815142479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zellij.nix b/nixos/modules/services/misc/zellij.nix
> @@ -0,0 +1,134 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.web.ip != "127.0.0.1" -> (cfg.web.certificate != null && cfg.web.key != null);
> +        message = "Cannot bind to non-loopback IP: 0.0.0.0 without an SSL certificate, please set `services.zellij.web.certificate` and `services.zellij.web.key`. See https://github.com/zellij-org/zellij/issues/4347#issuecomment-3160010870";

Should we hint people how to use nginx with http acme?
