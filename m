From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiri: fix build with system sqlite
Date: Tue, 10 Nov 2026 16:39:34 +0000
Message-ID: <586237.patch.fbe95b0204a3@nixpkgs.nixlore.dev>
In-Reply-To: <586237@nixpkgs.nixlore.dev>
References: <586237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586237/commits/fbe95b0204a38b61a1415667c3777d0d37a957cd
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiri/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
index f43a53d8ba03..1c3fafdbfaa7 100644
--- a/pkgs/by-name/ch/chiri/package.nix
+++ b/pkgs/by-name/ch/chiri/package.nix
@@ -19,6 +19,7 @@
   glib-networking,
   libayatana-appindicator,
   openssl,
+  sqlite,
   webkitgtk_4_1,
 }:
 
@@ -61,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     glib-networking
