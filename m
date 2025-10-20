From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: v4l2loopback with testing kernel
Date: Mon, 20 Oct 2025 13:18:16 +0000
Message-ID: <453831.c3422033140@nixpkgs.nixlore.dev>
In-Reply-To: <453831@nixpkgs.nixlore.dev>
References: <453831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453831#issuecomment-3422033140
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> enable v4l2loopback with testing kernel
> 
> Something like
> ```nix
>   boot = {
>     kernelPackages = pkgs.linuxPackages_testing;
>     extraModulePackages = with config.boot.kernelPackages; [
>       v4l2loopback
>     ];
>     extraModprobeConfig = ''
>       options v4l2loopback devices=1 video_nr=1 card_label="OBS Cam" exclusive_caps=1
>     '';
> ```

You can just build `linuxPackages_testing.v4l2loopback` directly instead. And which commit are you building from?
