From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtwebengine: fix on darwin, cleanup
Date: Sun, 26 Jul 2026 21:25:18 +0000
Message-ID: <538261.rc3653465614@nixpkgs.nixlore.dev>
In-Reply-To: <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev> <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261#discussion_r3653465614
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix

This helps with the build.

```diff
@@ -102,7 +104,14 @@ qtModule {
 
   # ninja builds some components with -Wno-format,
   # which cannot be set at the same time as -Wformat-security
-  hardeningDisable = [ "format" ];
+  hardeningDisable = [
+    "format"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Chromium's Darwin toolchain defines _LIBCPP_HARDENING_MODE itself.
+    "libcxxhardeningfast"
+    "libcxxhardeningextensive"
+  ];
 
   patches = [
     # Don't assume /usr/share/X11, and also respect the XKB_CONFIG_ROOT
```
