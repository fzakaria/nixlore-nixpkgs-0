From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sdbus-cpp{,_2}: fix cmake flags
Date: Tue, 30 Sep 2025 17:11:34 +0000
Message-ID: <447542.patch.558b21202404@nixpkgs.nixlore.dev>
In-Reply-To: <447542@nixpkgs.nixlore.dev>
References: <447542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447542/commits/558b212024041c84df14b3dd01b7dc26c169ef26
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdbus-cpp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index e6ed30dd149a..dbafce9ac1cc 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -35,7 +35,9 @@ let
       ];
 
       cmakeFlags = [
-        (lib.cmakeBool "BUILD_CODE_GEN" true)
+        (lib.cmakeBool (
+          if lib.versionOlder finalAttrs.version "2.0.0" then "BUILD_CODE_GEN" else "SDBUSCPP_BUILD_CODEGEN"
+        ) true)
       ];
 
       meta = {
