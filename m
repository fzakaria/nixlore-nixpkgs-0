From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlite: Enable tests
Date: Sun, 09 Nov 2025 13:57:14 +0000
Message-ID: <460060.patch.8631b2911cb6@nixpkgs.nixlore.dev>
In-Reply-To: <460060@nixpkgs.nixlore.dev>
References: <460060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460060/commits/8631b2911cb68b6e0ca85f4036054b8c0270a261
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible after parent commit

Though this does increase build time from ~2 mins to ~12mins on my machine
---
 pkgs/development/libraries/sqlite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index c58f52be9527..a06c1592df0f 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
     mv sqlite-doc-${archiveVersion version} $doc/share/doc/sqlite
   '';
 
-  doCheck = false; # fails to link against tcl
+  doCheck = true;
 
   passthru = {
     tests = {
