From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tqftpserv: 1.1 -> 1.1-unstable-2025-08-01
Date: Tue, 02 Dec 2025 15:07:36 +0000
Message-ID: <467157.patch.8193b403d2eb@nixpkgs.nixlore.dev>
In-Reply-To: <467157@nixpkgs.nixlore.dev>
References: <467157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467157/commits/8193b403d2ebb0de1560113d370ecd5678e5422c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/tq/tqftpserv/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
index e8541d26f6d4..774d25b3af5a 100644
--- a/pkgs/by-name/tq/tqftpserv/package.nix
+++ b/pkgs/by-name/tq/tqftpserv/package.nix
@@ -12,13 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tqftpserv";
-  version = "1.1";
+  # Use unstable for fixed systemd service
+  # with removed qrtr-ns dependency.
+  version = "1.1-unstable-2025-08-01";
 
   src = fetchFromGitHub {
     owner = "linux-msm";
     repo = "tqftpserv";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Djw2rx1FXYYPXs6Htq7jWcgeXFvfCUoeidKtYUvTqZU=";
+    rev = "408ca1ed5e4e0a9ac3650b13d3f3c60079b3e2a3";
+    hash = "sha256-IlM/HVdo/7cA9NnJrCW/B0yKks5jWYqxRyy3ay4wDr8=";
   };
 
   buildInputs = [
@@ -45,5 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/andersson/tqftpserv";
     license = licenses.bsd3;
     platforms = platforms.aarch64;
+    mainProgram = "tqftpserv";
   };
 })
