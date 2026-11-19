From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cadical: fix darwin build
Date: Thu, 19 Nov 2026 15:31:21 +0000
Message-ID: <590499.patch.f5c688636547@nixpkgs.nixlore.dev>
In-Reply-To: <590499@nixpkgs.nixlore.dev>
References: <590499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590499/commits/f5c688636547b8ecbe98c5c9685e6117b1f07050
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cadical/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
index 1a6d9156713a..0b09ddf4a261 100644
--- a/pkgs/by-name/ca/cadical/package.nix
+++ b/pkgs/by-name/ca/cadical/package.nix
@@ -70,9 +70,18 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   # Racy/flaky tests that sometimes spontaneously combust on darwin.
   +
-    lib.optionalString (stdenv.hostPlatform.isDarwin && (lib.versionAtLeast finalAttrs.version "2.1.1"))
+    lib.optionalString
+      (
+        stdenv.hostPlatform.isDarwin
+        && (lib.versionAtLeast finalAttrs.version "2.1.1")
+        && !(lib.versionAtLeast finalAttrs.version "3.1.0")
+      )
       ''
         substituteInPlace test/api/run.sh --replace-fail 'run parcompwrite' ""
+      ''
+  +
+    lib.optionalString (stdenv.hostPlatform.isDarwin && (lib.versionAtLeast finalAttrs.version "2.1.1"))
+      ''
         substituteInPlace test/api/run.sh --replace-fail 'run example_tracer' ""
       '';
 
