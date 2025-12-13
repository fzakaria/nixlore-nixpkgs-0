From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpdPackages.mod_tile: 0.7.2 -> 0.8.1
Date: Sat, 13 Dec 2025 19:52:49 +0000
Message-ID: <470531.patch.f524703b5b71@nixpkgs.nixlore.dev>
In-Reply-To: <470531@nixpkgs.nixlore.dev>
References: <470531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470531/commits/f524703b5b7137dcd4e78cb647514622f4c24680
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/apache-modules/mod_tile/default.nix    | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
index c7400c6d37f0..9733faa9168f 100644
--- a/pkgs/servers/http/apache-modules/mod_tile/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_tile/default.nix
@@ -16,18 +16,22 @@
   iniparser,
   libmemcached,
   mapnik,
+  ps,
+  jq,
+  memcached,
+  iana-etc,
   nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "mod_tile";
-  version = "0.7.2";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "openstreetmap";
     repo = "mod_tile";
     tag = "v${version}";
-    hash = "sha256-JC275LKsCeEo5DcIX0X7kcLoijQJqfJvBvw8xi2gwpk=";
+    hash = "sha256-zDe+pFzK16K+8I0v1Z7p83PIgQlVDbjcnD4vzwdB1Oo=";
   };
 
   nativeBuildInputs = [
@@ -68,6 +72,15 @@ stdenv.mkDerivation rec {
   # Do not run tests in parallel
   enableParallelChecking = false;
 
+  nativeCheckInputs = [
+    iana-etc
+    ps
+  ]
+  ++ lib.filter (pkg: !pkg.meta.broken) [
+    jq
+    memcached
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
