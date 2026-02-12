From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photoview: init at 2.4.0
Date: Thu, 12 Feb 2026 18:59:54 +0000
Message-ID: <488876.rc2800573264@nixpkgs.nixlore.dev>
In-Reply-To: <488876.patch.50bdee5132f6@nixpkgs.nixlore.dev>
References: <488876@nixpkgs.nixlore.dev> <488876.patch.50bdee5132f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488876#discussion_r2800573264
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoview.nix b/nixos/modules/services/web-apps/photoview.nix
> @@ -0,0 +1,261 @@
> [...]
> +      environment = {
> +        PHOTOVIEW_DATABASE_DRIVER = cfg.database.type;
> +        PHOTOVIEW_LISTEN_IP = cfg.host;
> +        PHOTOVIEW_LISTEN_PORT = toString cfg.port;
> +        PHOTOVIEW_MEDIA_CACHE = "/var/cache/photoview";
> +        PHOTOVIEW_DISABLE_FACE_RECOGNITION = boolToBinary cfg.settings.disableFaceRecognition;
> +        PHOTOVIEW_DISABLE_VIDEO_ENCODING = boolToBinary cfg.settings.disableVideoEncoding;
> +        PHOTOVIEW_DISABLE_RAW_PROCESSING = boolToBinary cfg.settings.disableRawProcessing;

```suggestion
        PHOTOVIEW_DISABLE_FACE_RECOGNITION = toString cfg.settings.disableFaceRecognition;
        PHOTOVIEW_DISABLE_VIDEO_ENCODING = toString cfg.settings.disableVideoEncoding;
        PHOTOVIEW_DISABLE_RAW_PROCESSING = toString cfg.settings.disableRawProcessing;
```

`toString` on a bool maps `true` to "1" and `false` to "", which looks to be compatible with photoview's environment parsing.
