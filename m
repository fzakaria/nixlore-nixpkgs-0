From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcamera: 0.7.0 -> 0.7.2
Date: Sat, 04 Jul 2026 10:23:20 +0000
Message-ID: <530557.rc3522985936@nixpkgs.nixlore.dev>
In-Reply-To: <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
References: <530557@nixpkgs.nixlore.dev> <530557.patch.038675afe21c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530557#discussion_r3522985936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -18,21 +18,25 @@
>    python3Packages,
>    udev,
>    libpisp,
> +  libglvnd,
>    withTracing ? lib.meta.availableOn stdenv.hostPlatform lttng-ust,
>    lttng-ust, # withTracing
>    withQcam ? false,
> +  withSoftispGPU ? true, # software ISP GPU acceleration

```suggestion
  withSoftispGPU ? true, # software ISP GPU acceleration
  withQcam ? false, # cannot be enabled per default as it causes infinite recursion
```
