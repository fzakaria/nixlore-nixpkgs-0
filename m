From: "Cryolitia PukNgae" <cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wsjtz: 2.0.18 -> 2.0.19
Date: Fri, 16 Oct 2026 10:45:53 +0000
Message-ID: <574794.patch.f27bc9e6bd85@nixpkgs.nixlore.dev>
In-Reply-To: <574794@nixpkgs.nixlore.dev>
References: <574794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574794/commits/f27bc9e6bd85ff9188dd3a7f0da4573c8216dfaa
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsjtz/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index 8868dcb6d9ee..9275191a433e 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -7,15 +7,22 @@
 wsjtx.overrideAttrs (
   finalAttrs: old: {
     pname = "wsjtz";
-    version = "2.0.18";
+    version = "2.0.19";
 
     src = fetchFromGitHub {
       owner = "sq9fve";
       repo = "wsjt-z";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YxO4pSdKKeO0Ye7Ay/0gdjPvceLbC5eMQk1ZBh1ZHCw=";
+      hash = "sha256-E2uXkGP+7I4ToUcKhQ5lwDN5q88IH7x6tzUkUgX8uDc=";
     };
 
+    # GCC 16 warns about uninitialized fields in HRDTransceiver's placement-new
+    # message handling. Upstream's -Werror turns these warnings into build failures.
+    postPatch = (old.postPatch or "") + ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail " -Werror " " "
+    '';
+
     postInstall = ''
       mv $out/bin/wsjtx $out/bin/wsjtz
       mv $out/bin/wsjtx_app_version $out/bin/wsjtz_app_version
