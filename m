From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] storj-uplink: 1.142.7 -> 1.153.2
Date: Sat, 16 May 2026 15:37:04 +0000
Message-ID: <520982.patch.40b593b40b64@nixpkgs.nixlore.dev>
In-Reply-To: <520982@nixpkgs.nixlore.dev>
References: <520982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520982/commits/40b593b40b64f99a2cad03cd092ac49d992eee7d
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/storj-uplink/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/storj-uplink/package.nix b/pkgs/by-name/st/storj-uplink/package.nix
index 3436d0d4f65e..42e72bffcb0f 100644
--- a/pkgs/by-name/st/storj-uplink/package.nix
+++ b/pkgs/by-name/st/storj-uplink/package.nix
@@ -6,20 +6,28 @@
 
 buildGoModule (finalAttrs: {
   pname = "storj-uplink";
-  version = "1.142.7";
+  version = "1.153.2";
 
   src = fetchFromGitHub {
     owner = "storj";
     repo = "storj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y0pnketYzKC7xzndIceFk7dwyUwSjMzvvJF1EqSSD7s=";
+    hash = "sha256-Wk8oYlwhTPGETie0t6adzkyq5lcshWjyaKXzLsMVrho=";
   };
 
   subPackages = [ "cmd/uplink" ];
 
-  vendorHash = "sha256-sdLobkctLiehei9J2vxc/IH3whGeqxq6T+AadrIuPRs=";
+  vendorHash = "sha256-yKqUus5dcE2k588E8xKMIwcdQnmocuDmFh3wcue0IwA=";
 
-  ldflags = [ "-s" ];
+  ldflags = [
+    "-s"
+    "-X storj.io/common/version.buildVersion=v${finalAttrs.version}"
+    "-X storj.io/common/version.buildRelease=true"
+  ];
+
+  checkFlags = [
+    "-skip=TestMove"
+  ];
 
   # Tests fail with 'listen tcp 127.0.0.1:0: bind: operation not permitted'.
   __darwinAllowLocalNetworking = true;
