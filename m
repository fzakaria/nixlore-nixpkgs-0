From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sun, 17 May 2026 13:18:00 +0000
Message-ID: <519117.rc3254692764@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.790b03919754@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.790b03919754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3254692764
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -24,19 +29,65 @@ in
> [...]
> +        autoStart = lib.mkOption {
> +          type = lib.types.bool;
> +          default = false;
> +          description = ''
> +            Whether to start the GPU Screen Recorder overlay UI automatically
> +            on login via a systemd user service.
> +          '';
> +        };

```suggestion
        autoStart = lib.mkEnableOption "" // {
          description = ''
            Whether to start the GPU Screen Recorder overlay UI automatically
            on login via a systemd user service.
          '';
        };
```
