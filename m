From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/v4l2-relayd: fix buffer starvation and restart rate limiting
Date: Tue, 29 Sep 2026 23:15:25 +0000
Message-ID: <567542.rc4139278740@nixpkgs.nixlore.dev>
In-Reply-To: <567542.patch.4e71acfd8571@nixpkgs.nixlore.dev>
References: <567542@nixpkgs.nixlore.dev> <567542.patch.4e71acfd8571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567542#discussion_r4139278740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/v4l2-relayd.nix b/nixos/modules/services/video/v4l2-relayd.nix
> @@ -52,6 +52,16 @@ let
> [...]
>  
> +        bufferCount = mkOption {
> +          type = types.ints.positive;
> +          default = 8;
> +          description = ''
> +            How many buffers to allocate for the v4l2loopback device. The
> +            module default of 2 is too few for GStreamer to keep writing
> +            while a consumer holds one.

```suggestion
            How many buffers to allocate for the v4l2loopback device.
            The program default of 2 is not enough for consuming GStreamer.
```
