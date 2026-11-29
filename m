From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-geoip: enable structuredAttrs and strictDeps
Date: Sun, 29 Nov 2026 23:19:45 +0000
Message-ID: <595287.patch.eeb2672cfd45@nixpkgs.nixlore.dev>
In-Reply-To: <595287@nixpkgs.nixlore.dev>
References: <595287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595287/commits/eeb2672cfd45224f110ed6938a38d9519652f433
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-geoip/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/v2/v2ray-geoip/package.nix b/pkgs/by-name/v2/v2ray-geoip/package.nix
index e7546a695694..2391e28ad3ef 100644
--- a/pkgs/by-name/v2/v2ray-geoip/package.nix
+++ b/pkgs/by-name/v2/v2ray-geoip/package.nix
@@ -11,6 +11,8 @@ let
     pname = "v2ray-geoip";
     version = "202501190004";
 
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "geoip";
@@ -33,6 +35,9 @@ stdenvNoCC.mkDerivation {
   inherit (generator) pname src;
   inherit (dbip-country-lite) version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ generator ];
 
   buildPhase = ''
