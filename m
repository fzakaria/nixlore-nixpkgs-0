From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] dawarich: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 01:50:54 +0000
Message-ID: <488549.patch.484c476c7518@nixpkgs.nixlore.dev>
In-Reply-To: <488549@nixpkgs.nixlore.dev>
References: <488549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488549/commits/484c476c75186302c82e0ad012d3fcd1dc561094
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dawarich/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 81154d401d6d..c2b9b425f16d 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -64,10 +64,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = sources.npmHash;
   };
 
-  RAILS_ENV = "production";
-  NODE_ENV = "production";
-  REDIS_URL = ""; # build error if not defined
-  TAILWINDCSS_INSTALL_DIR = "${tailwindcss_3}/bin";
+  env = {
+    RAILS_ENV = "production";
+    NODE_ENV = "production";
+    REDIS_URL = ""; # build error if not defined
+    TAILWINDCSS_INSTALL_DIR = "${tailwindcss_3}/bin";
+  };
 
   nativeBuildInputs = [
     nodejs
