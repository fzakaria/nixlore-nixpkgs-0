From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoview: init at 2.4.0
Date: Thu, 12 Feb 2026 18:50:39 +0000
Message-ID: <488876.rc2800531323@nixpkgs.nixlore.dev>
In-Reply-To: <488876.patch.50bdee5132f6@nixpkgs.nixlore.dev>
References: <488876@nixpkgs.nixlore.dev> <488876.patch.50bdee5132f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488876#discussion_r2800531323
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoview.nix b/nixos/modules/services/web-apps/photoview.nix
> @@ -0,0 +1,261 @@
> [...]
> +      }
> +      // lib.optionalAttrs (cfg.settings.videoEncoder != null) {
> +        PHOTOVIEW_VIDEO_ENCODER = cfg.settings.videoEncoder;
> +      };
> +
> +      script = ''
> +        export ${dbUrl.${cfg.database.type}}
> +        exec ${cfg.package}/bin/photoview

```suggestion
        exec ${lib.getExe cfg.package}
```
