From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Wed, 09 Dec 2026 03:10:24 +0000
Message-ID: <590449.c7538966066@nixpkgs.nixlore.dev>
In-Reply-To: <590449@nixpkgs.nixlore.dev>
References: <590449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590449#issuecomment-7538966066
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on x86_64-linux, aarch64-linux and aarch64-darwin and I found some issues. I'm gonna share each one as a separate comment to make it easier to go through them.

On x86_64-linux I noticed this in the log at startup:

> ERROR theseus::state: Failed to set up sandboxing: searching for `bwrap` executable

After some investigation it seems the sandbox looks for `bwrap` and `xdg-dbus-proxy` in `PATH`, but `bwrap` was missing. Diff that fixed it for me:

bubblewrap diff
```diff
diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -33,6 +33,7 @@
   libxext,
   libxcursor,
   libx11,
+  bubblewrap,
   xdg-dbus-proxy,
   xrandr,
 }:
@@ -95,6 +96,7 @@ symlinkJoin {
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
         --prefix PATH : ${
           lib.makeBinPath [
+            bubblewrap
             xdg-dbus-proxy
             xrandr
           ]
```
With sandboxing set to "Unrecognized" or "Always", instances that need the sandbox refuse to launch with "sandboxing is unavailable on this system". The default is "Never", so that could easily go unnoticed.
