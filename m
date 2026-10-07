From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Wed, 07 Oct 2026 18:11:10 +0000
Message-ID: <558714.rc4210333843@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4210333843
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,557 @@
> [...]
> +  libxcursor,
> +  libxext,
> +  libxinerama,
> +  libxkbcommon,
> +  libxml2,
> +  libxpm,
> +  live555,
> +  lua5,

suggestion: Could we use `lua5_5_compat` instead of `lua5` here? #569839 turns `lua5` into an alias, so whichever of these PRs lands second has to touch this input anyway. VLC 4 is also ready for newer Lua: upstream's contribs build it against [Lua 5.4.4](https://code.videolan.org/videolan/vlc/-/blob/15b71e3fa6d49ed2845dfb1324760984eae6101c/contrib/src/lua/rules.mak#L3-4), and [77c9d19](https://code.videolan.org/videolan/vlc/-/commit/77c9d1932ce85f62a42c1d5c5e457d03fac385ad) fixed the build with Lua 5.5's `luac`.

It does have to be the compat variant. [`httprequests.lua:37`](https://code.videolan.org/videolan/vlc/-/blob/15b71e3fa6d49ed2845dfb1324760984eae6101c/share/lua/intf/modules/httprequests.lua#L37) still calls `math.pow`, which plain `lua5_5` doesn't provide, so with plain `lua5_5` the HTTP interface's `/requests/status.json` fails with `attempt to call a nil value (field 'pow')`.

```diff
--- a/pkgs/by-name/vl/vlc4/package.nix
+++ b/pkgs/by-name/vl/vlc4/package.nix
@@ -80,3 +80,3 @@
   live555,
-  lua5,
+  lua5_5_compat,
   ncurses,
@@ -170,3 +170,3 @@ stdenv.mkDerivation (finalAttrs: {
     flex
-    lua5
+    lua5_5_compat
     perl
@@ -251,3 +251,3 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
-    lua5
+    lua5_5_compat
     ncurses
```
