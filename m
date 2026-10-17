From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container: move env vars into env
Date: Sat, 17 Oct 2026 12:21:48 +0000
Message-ID: <575227.patch.5e2bf48bec37@nixpkgs.nixlore.dev>
In-Reply-To: <575227@nixpkgs.nixlore.dev>
References: <575227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575227/commits/5e2bf48bec378089c5d99189dba35ea8237ee8e7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
index 352dcefb5838..b9abb47b07dd 100644
--- a/pkgs/by-name/co/container/package.nix
+++ b/pkgs/by-name/co/container/package.nix
@@ -67,10 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
   # macOS Nix store paths do not exist there
   dontPatchShebangs = true;
 
-  RELEASE_VERSION = finalAttrs.version;
+  env = {
+    RELEASE_VERSION = finalAttrs.version;
 
-  # The release archive has no Git metadata
-  GIT_COMMIT = "unknown";
+    # The release archive has no Git metadata
+    GIT_COMMIT = "unknown";
+  };
 
   # SwiftPM's default installer does not provide upstream's plugin layout
   installPhase = ''
