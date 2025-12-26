From: "leo.ng" <137068225+chungyinleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qbt_go: 2.2.0 -> 2.3.0
Date: Fri, 26 Dec 2025 18:45:17 +0000
Message-ID: <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
In-Reply-To: <474398@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398/commits/64132ec18748ed4018234abc217233ac09e2ddc1
X-GitHub-Login: chungyinleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update

structuredAttrs
---
 pkgs/by-name/qb/qbt_go/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qb/qbt_go/package.nix b/pkgs/by-name/qb/qbt_go/package.nix
index fac9f50ad625..dd30287af371 100644
--- a/pkgs/by-name/qb/qbt_go/package.nix
+++ b/pkgs/by-name/qb/qbt_go/package.nix
@@ -8,19 +8,21 @@
 
 buildGoModule rec {
   pname = "qbt_go";
-  version = "2.2.0";
+  version = "2.3.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ludviglundgren";
     repo = "qbittorrent-cli";
     tag = "v${version}";
-    hash = "sha256-7d5z/+948tfxkrs/s9Zv9guCCEIOuZhE9P954N4TD/g=";
+    hash = "sha256-T2U7DP1LsRv1PJwsA3tl2gkUONZ/g/l/eulhSMBp4OQ=";
   };
 
-  vendorHash = "sha256-we4iI4s8PvBak67lTZZ3jLThQ3bqBhkEh3QRGcQgH80=";
+  vendorHash = "sha256-x9WarAz+EQ4PDn1+tRNzhMoNvmP6BuMf7fylLsR2JCQ=";
 
   postPatch = ''
-    substituteInPlace cmd/qbt/main.go \
+    substituteInPlace cmd/root.go \
       --replace-fail 'Use:   "qbt"' 'Use:   "qbt_go"'
     mv cmd/qbt cmd/qbt_go
   '';
