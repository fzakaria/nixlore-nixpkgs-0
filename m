From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: add service
Date: Thu, 20 Aug 2026 12:14:29 +0000
Message-ID: <446117.rc3821443184@nixpkgs.nixlore.dev>
In-Reply-To: <446117.rc3815142479@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev> <446117.rc3815142479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117#discussion_r3821443184
X-GitHub-Login: pinage404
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

I don't know how to use them together
