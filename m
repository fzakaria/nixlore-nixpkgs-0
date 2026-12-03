From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonlight-qt: capture system shortcuts on darwin
Date: Thu, 03 Dec 2026 14:05:53 +0000
Message-ID: <596626.rc4785868049@nixpkgs.nixlore.dev>
In-Reply-To: <596626.patch.1ee869ad9538@nixpkgs.nixlore.dev>
References: <596626@nixpkgs.nixlore.dev> <596626.patch.1ee869ad9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596626#discussion_r4785868049
X-GitHub-Login: pbsds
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

considering this is a private undocumented thing subject to bitrot, i'd prefer to not support it officially but instead allow for downstream users to easily enable such defines

consider
```suggestion
  # to enable private/undocumented features
  extraDefines ? {};
```

Where the override would look like

```nix
sdl3.override { extraDefines.SDL_MAC_NO_SANDBOX="1"; }
```
