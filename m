From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libimobiledevice: fix ostrace memory leak
Date: Mon, 02 Nov 2026 00:31:43 +0000
Message-ID: <582026.patch.315b92fada46@nixpkgs.nixlore.dev>
In-Reply-To: <582026@nixpkgs.nixlore.dev>
References: <582026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582026/commits/315b92fada46073be8acb2b4eae365859c3a82ee
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimobiledevice/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libimobiledevice/package.nix b/pkgs/by-name/li/libimobiledevice/package.nix
index 9320772113f8..3bb29c4e8585 100644
--- a/pkgs/by-name/li/libimobiledevice/package.nix
+++ b/pkgs/by-name/li/libimobiledevice/package.nix
@@ -26,6 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SWWsa7asCXpcz80VNhxoePWr74QY8SP0byGSCp+nGG0=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "0001-ostrace-fix-memory-leak.patch";
+      url = "https://github.com/libimobiledevice/libimobiledevice/commit/5ca453f9e3950b1f24b51e4cdf255236e34254c4.patch";
+      hash = "sha256-4QFwnE5Es3pjbQgqwsGmkMsdyyyfmXrmlb5d73vcK2U=";
+    })
+  ];
+
   preAutoreconf = ''
     export RELEASE_VERSION=${finalAttrs.version}
   '';
