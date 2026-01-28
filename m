From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pgpool: split out, dev, lib outputs
Date: Wed, 28 Jan 2026 23:43:56 +0000
Message-ID: <484902.patch.900ccdd56646@nixpkgs.nixlore.dev>
In-Reply-To: <484902@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902/commits/900ccdd5664689a69b4967797f784355281e46c5
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgpool/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
index cff4e00e938d..bb748758187b 100644
--- a/pkgs/by-name/pg/pgpool/package.nix
+++ b/pkgs/by-name/pg/pgpool/package.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pgpool-II";
   version = "4.7.1";
 
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
   src = fetchFromGitHub {
     owner = "pgpool";
     repo = "pgpool2";
