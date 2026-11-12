From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] string-view-lite: fix darwin build
Date: Thu, 12 Nov 2026 20:19:40 +0000
Message-ID: <587359.patch.e52abc5c26a4@nixpkgs.nixlore.dev>
In-Reply-To: <587359@nixpkgs.nixlore.dev>
References: <587359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587359/commits/e52abc5c26a417902f6b735011685deba525210b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/st/string-view-lite/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/st/string-view-lite/package.nix b/pkgs/by-name/st/string-view-lite/package.nix
index a5d8990c5a9d..01bf64b3045e 100644
--- a/pkgs/by-name/st/string-view-lite/package.nix
+++ b/pkgs/by-name/st/string-view-lite/package.nix
@@ -18,6 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-L22wItXKg+W2bchdHwGLagRlBCkUNKGs31dUwvAZUro=";
   };
 
+  # libc++ leaves __scope_guard's move constructor undefined before C++17 and relies on copy
+  # elision, so the tests fail to link with -fno-elide-constructors
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail " -fno-elide-constructors" ""
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
