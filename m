From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: add support for wayland keyboard inhibit
Date: Sat, 24 Oct 2026 15:18:40 +0000
Message-ID: <577915.c6385919220@nixpkgs.nixlore.dev>
In-Reply-To: <577915@nixpkgs.nixlore.dev>
References: <577915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577915#issuecomment-6385919220
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs, and thanks for the detailed write-up and the WAYLAND_DEBUG trace — the mechanism checks out: CMake gets the scanner path from wayland-scanner.pc via pkg_get_variable, and wayland is a genuine runtime dependency (DT_NEEDED libwayland-client.so.0).

A couple of non-blocking cleanups I'd suggest before merge:

- pkg-config is already added by buildFlutterApplication on Linux (build-flutter-application.nix:166-176), so listing it here is a no-op.
- wayland-scanner doesn't need to be in nativeBuildInputs: CMake never looks it up on PATH; it takes the absolute path from wayland-scanner.pc, and under strictDeps it's the buildInputs entry that puts that .pc on PKG_CONFIG_PATH.

Since upstream gates this behind pkg_check_modules(... QUIET) plus an EXISTS check on the XML, a missing input silently compiles the feature out instead of failing the build. A comment here would prevent a future cleanup from regressing it silently:

```patch
@@ -32,7 +32,6 @@
   openssl,
-  pkg-config,
   wayland,
@@ -125,8 +124,6 @@
     perl
-    pkg-config
-    wayland-scanner
   ];
@@ -149,6 +146,8 @@
     wayland-protocols
+    # CMake reads the scanner path from wayland-scanner.pc; under strictDeps,
+    # only buildInputs contribute to PKG_CONFIG_PATH.
     wayland-scanner
```

Also, could you rebase onto master instead of merging it in? Lint / commits currently fails with “merging is discouraged” and the merge commit subject doesn't match the commit message format. A rebase also lets you fold these tweaks in before the next CI run.
