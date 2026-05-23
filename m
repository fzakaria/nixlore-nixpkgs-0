From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxStable: add patch for CVE-2026-9256
Date: Sat, 23 May 2026 07:44:20 +0000
Message-ID: <523267.patch.ddda31615e8d@nixpkgs.nixlore.dev>
In-Reply-To: <523267@nixpkgs.nixlore.dev>
References: <523267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523267/commits/ddda31615e8d649d9f955b6e87feb11ffe6427d0
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://my.f5.com/manage/s/article/K000161377

Not-cherry-picked-because: different version than in unstable
---
 pkgs/servers/http/nginx/stable.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 2c8e25ed5ca9..3e17987dc4d0 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -36,5 +36,10 @@ callPackage ./generic.nix args {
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
