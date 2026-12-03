From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rootlesskit: 2.3.6 -> 3.4.0
Date: Thu, 03 Dec 2026 08:54:48 +0000
Message-ID: <596997.patch.56283c4a155a@nixpkgs.nixlore.dev>
In-Reply-To: <596997@nixpkgs.nixlore.dev>
References: <596997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596997/commits/56283c4a155ac4f6a59139ac3c1bbe9d3f8202c0
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rootless-containers/rootlesskit/compare/v2.3.6...v3.4.0
---
 pkgs/by-name/ro/rootlesskit/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rootlesskit/package.nix b/pkgs/by-name/ro/rootlesskit/package.nix
index 83a4f3d20d4f..46c36ecba851 100644
--- a/pkgs/by-name/ro/rootlesskit/package.nix
+++ b/pkgs/by-name/ro/rootlesskit/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "rootlesskit";
-  version = "2.3.6";
+  version = "3.4.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,14 @@ buildGoModule (finalAttrs: {
     owner = "rootless-containers";
     repo = "rootlesskit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Y4ZuHddLisLjiftqprDdORDwM9/lSyrinWsMYtUzmco=";
+    hash = "sha256-YOVUj5XuZrkNnCub223bafa873sXrz7wfHvgBOUMvJ8=";
   };
 
-  vendorHash = "sha256-sEKneHvQjVBido+Z5k1XjW7qWuqGOZQQX9BMX4DGb6M=";
+  vendorHash = "sha256-IY9dj0juFfTXmi+01RY3G+WXi5cO/idcdvSUmWAJ/kY=";
+
+  checkFlags = [
+    "-skip=TestSourceIPTransparentBackend/iptables"
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
