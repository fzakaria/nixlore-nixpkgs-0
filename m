From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netvisor: init at 0.11.1
Date: Wed, 26 Nov 2025 01:07:51 +0000
Message-ID: <460039.rc2562286185@nixpkgs.nixlore.dev>
In-Reply-To: <460039.rc2558072623@nixpkgs.nixlore.dev>
References: <460039@nixpkgs.nixlore.dev> <460039.rc2558072623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460039#discussion_r2562286185
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netvisor.nix b/nixos/modules/services/monitoring/netvisor.nix
> @@ -0,0 +1,334 @@
> [...]
> +            description = "Frontend uses this variable to contact backend, variables used for NGINX virtual host.";
> +          };
> +          publicPort = lib.mkOption {
> +            type = lib.types.port;
> +            default = config.services.nginx.defaultHTTPListenPort;
> +            defaultText = lib.literalExpression "config.services.nginx.defaultHTTPListenPort";
> +            description = "Frontend uses this variable to contact backend, needs to be changed if SSL is used.";
> +          };

Yes, I removed the options now that you use `window.location.origin` for the backend url https://github.com/mayanayza/netvisor/blob/8de5a2a94be75cf9607c4710b341d26565033bce/ui/src/lib/shared/utils/api.ts#L14
