From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: add option for disabling vulkan and libusb dependencies
Date: Tue, 03 Feb 2026 16:40:27 +0000
Message-ID: <485834.rc2759988183@nixpkgs.nixlore.dev>
In-Reply-To: <485834.rc2750661748@nixpkgs.nixlore.dev>
References: <485834@nixpkgs.nixlore.dev> <485834.rc2750661748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485834#discussion_r2759988183
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -170,6 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      (lib.cmakeBool "SDL_ALSA" alsaSupport)
>      (lib.cmakeBool "SDL_DBUS" dbusSupport)
> +    (lib.cmakeBool "SDL_HIDAPI_LIBUSB" libusbSupport)

The rebuilds are due to darwin which I had forgotten about while making the suggestion above, we should get to 0 rebuilds with this change:

```diff
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 933d8ee22b29..c7aa9d19887e 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -199,7 +199,9 @@ stdenv.mkDerivation (finalAttrs: {
       && !(x11Support || waylandSupport)
     ))
   ]
-  ++ lib.optional (!libusbSupport) (lib.cmakeBool "SDL_HIDAPI_LIBUSB" false)
+  ++ lib.optional (libusbSupport != stdenv.hostPlatform.isLinux) (
+    lib.cmakeBool "SDL_HIDAPI_LIBUSB" libusbSupport
+  )
   ++ lib.optional (!vulkanSupport) (lib.cmakeBool "SDL_VULKAN" false);
 
   doCheck = true;
```
