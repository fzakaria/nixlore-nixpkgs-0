From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonlight-qt: capture system shortcuts on darwin
Date: Fri, 04 Dec 2026 09:13:40 +0000
Message-ID: <596626.rc4797787664@nixpkgs.nixlore.dev>
In-Reply-To: <596626.rc4785868049@nixpkgs.nixlore.dev>
References: <596626@nixpkgs.nixlore.dev> <596626.rc4785868049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596626#discussion_r4797787664
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -59,6 +59,8 @@
>    vulkanSupport ? true,
>    waylandSupport ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAndroid,
>    x11Support ? !stdenv.hostPlatform.isAndroid && !stdenv.hostPlatform.isWindows,
> +  # lets keyboard grabs block system hotkeys through private API, which App Sandboxed apps cannot use
> +  darwinKeyboardGrabSupport ? false,

Thanks, makes sense and I have already adjusted it.
