From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsoup_3: run tests by default on linux
Date: Sat, 07 Nov 2026 16:35:34 +0000
Message-ID: <584564.patch.0a11fe69b5b0@nixpkgs.nixlore.dev>
In-Reply-To: <584564@nixpkgs.nixlore.dev>
References: <584564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584564/commits/0a11fe69b5b0a81012eebc5ed0204514c7b91c09
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously, tests were not run by default with a comment that only
hsts-related tests were failing. we now have a good mechanism for
disabling tests with meson, which we did not have at the time this was
written, so let's use it.
---
 pkgs/by-name/li/libsoup_3/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsoup_3/package.nix b/pkgs/by-name/li/libsoup_3/package.nix
index aca894fafc34..82232db9cba9 100644
--- a/pkgs/by-name/li/libsoup_3/package.nix
+++ b/pkgs/by-name/li/libsoup_3/package.nix
@@ -91,8 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
   # TODO: For some reason the pkg-config setup hook does not pick this up.
   env.PKG_CONFIG_PATH = "${libnghttp2.dev}/lib/pkgconfig";
 
-  # HSTS tests fail.
-  doCheck = false;
+  # the darwin sandbox does not allow the protocols required for many of these tests
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  disabledTests = [
+    "hsts-test"
+    "hsts-db-test"
+  ];
+
   separateDebugInfo = true;
 
   postPatch = ''
