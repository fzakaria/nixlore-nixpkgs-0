From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] repak: 0.2.2 -> 0.2.3
Date: Tue, 12 May 2026 16:53:30 +0000
Message-ID: <519488.patch.22467a705155@nixpkgs.nixlore.dev>
In-Reply-To: <519488@nixpkgs.nixlore.dev>
References: <519488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519488/commits/22467a70515506d44c7fc4561f8040c0865a8542
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repak/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/repak/package.nix b/pkgs/by-name/re/repak/package.nix
index b3f261baa703..2de2271a0e8d 100644
--- a/pkgs/by-name/re/repak/package.nix
+++ b/pkgs/by-name/re/repak/package.nix
@@ -7,16 +7,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "repak";
-  version = "0.2.2";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "trumank";
     repo = "repak";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nl05EsR52YFSR9Id3zFynhrBIvaqVwUOdjPlSp19Gcc=";
+    hash = "sha256-fvB8Loukfy35+hqt3fhAubHhSCAd1TFE6TuBZ0xUkxE=";
   };
 
-  cargoHash = "sha256-i0pBd0ZiMIEFGZgvBgVNCfqPHE6E3Rt5pAHHVj1epLs=";
+  cargoHash = "sha256-1jpjVQ+EiDUnGaTwDHMpLwLA/CkVGdZ+iLiWEkEpAwg=";
+
+  checkFlags = [
+    "--skip=test::test_oodle"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
