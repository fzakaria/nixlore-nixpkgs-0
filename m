From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxMainline: add patch for CVE-2026-9256
Date: Sat, 23 May 2026 07:44:19 +0000
Message-ID: <523267.patch.d3a81ed68f20@nixpkgs.nixlore.dev>
In-Reply-To: <523267@nixpkgs.nixlore.dev>
References: <523267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523267/commits/d3a81ed68f20b669165bd16f31fe4a22311cd93e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://my.f5.com/manage/s/article/K000161377

Not-cherry-picked-because: Different version than in unstable
---
 pkgs/servers/http/nginx/mainline.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index 7d09c2e947ec..99e49a97f6a3 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -47,5 +47,10 @@ callPackage ./generic.nix args {
       url = "https://github.com/nginx/nginx/commit/39d7d0ba0799fcff6baee52b6525f45739593cfd.patch";
       hash = "sha256-6PwV0iz4kQGGBwVk9129aH+TFzbSx3QSVpp22AoKQY4=";
     })
+    (fetchpatch {
+      name = "CVE-2026-9256.patch";
+      url = "https://github.com/nginx/nginx/commit/ca4f92a27464ae6c2082245e4f67048c633aa032.patch";
+      hash = "sha256-tf3KNIki5m8ADj+ghhSlVOsmY5yoLI1HH6/MID+UxbM=";
+    })
   ];
 }
