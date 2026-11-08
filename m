From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: fix default database directory
Date: Sun, 08 Nov 2026 02:42:31 +0000
Message-ID: <584801.patch.075ee4a69381@nixpkgs.nixlore.dev>
In-Reply-To: <584801@nixpkgs.nixlore.dev>
References: <584801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584801/commits/075ee4a693810e6743219df019fc40344bc08c1f
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clamav/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clamav/package.nix b/pkgs/by-name/cl/clamav/package.nix
index 57d9f71d49b4..9bd2937d741b 100644
--- a/pkgs/by-name/cl/clamav/package.nix
+++ b/pkgs/by-name/cl/clamav/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DAPP_CONFIG_DIRECTORY=/etc/clamav"
+    "-DDATABASE_DIRECTORY=/var/lib/clamav"
     "-DCVD_CERTS_DIRECTORY=${placeholder "out"}/share/clamav/certs"
   ]
   ++ lib.optionals systemdSupport [
