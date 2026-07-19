From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 7.2 -> 7.3
Date: Sun, 19 Jul 2026 06:35:37 +0000
Message-ID: <495978.c5014722322@nixpkgs.nixlore.dev>
In-Reply-To: <495978@nixpkgs.nixlore.dev>
References: <495978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495978#issuecomment-5014722322
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
   patches =
     patches
     ++ optional (
-      interactive && versionAtLeast version "7.2"
+      interactive && versionAtLeast version "7.2" && versionOlder version "7.3"
     ) ./fix-test-suite-failures-with-perl-5.42.patch
     ++ optional crossBuildTools ./cross-tools-flags.patch;

```

seems to fix it for me
