From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospike: make package deterministic by fixing gen_version - make package deterministic by setting SOURCE_DATE_EPOCH variable
Date: Sat, 11 Oct 2025 21:30:45 +0000
Message-ID: <451142.patch.724535fbc1a5@nixpkgs.nixlore.dev>
In-Reply-To: <451142@nixpkgs.nixlore.dev>
References: <451142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451142/commits/724535fbc1a56d6020d69ee957351d7dd8c8b440
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospike/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aerospike/package.nix b/pkgs/by-name/ae/aerospike/package.nix
index 416053245e82..acfc089ce1e5 100644
--- a/pkgs/by-name/ae/aerospike/package.nix
+++ b/pkgs/by-name/ae/aerospike/package.nix
@@ -37,7 +37,11 @@ stdenv.mkDerivation rec {
 
   preBuild = ''
     patchShebangs build/gen_version
-    substituteInPlace build/gen_version --replace 'git describe' 'echo ${version}'
+    substituteInPlace build/gen_version \
+      --replace-fail 'VERSION="$(git describe --abbrev=7)"' 'VERSION="${version}"' \
+      --replace-fail 'CE_SHA="$(git rev-parse HEAD)"' 'CE_SHA="${version}"' \
+      --replace-fail '$(date)' '$(date -u -d "@$SOURCE_DATE_EPOCH" 2>/dev/null || date -u -r "$SOURCE_DATE_EPOCH")'
+    patchShebangs build/os_version
   '';
 
   installPhase = ''
