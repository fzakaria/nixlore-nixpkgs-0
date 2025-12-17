From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-image-renderer: 5.0.11 -> 5.1.0
Date: Wed, 17 Dec 2025 22:10:24 +0000
Message-ID: <471825.patch.d1c67c920b3a@nixpkgs.nixlore.dev>
In-Reply-To: <471825@nixpkgs.nixlore.dev>
References: <471825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471825/commits/d1c67c920b3ace3f3b69289c6d1c7fa50c8e7f5b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #469473

ChangeLogs:
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.1.0
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.0.13
* https://github.com/grafana/grafana-image-renderer/releases/tag/v5.0.12
---
 pkgs/by-name/gr/grafana-image-renderer/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.nix b/pkgs/by-name/gr/grafana-image-renderer/package.nix
index eff4607b5091..3a231dee63bf 100644
--- a/pkgs/by-name/gr/grafana-image-renderer/package.nix
+++ b/pkgs/by-name/gr/grafana-image-renderer/package.nix
@@ -6,16 +6,20 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana-image-renderer";
-  version = "5.0.11";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "grafana-image-renderer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fHIxtIRCxxJVHUA3r1ddCpOAsJ8QCJoCbUWagFcj4+I=";
+    hash = "sha256-Y6S2noQ5XdDSfPM6to0p1IDM5poBLQVeg/g3sgQjlM8=";
   };
 
-  vendorHash = "sha256-wA1XeLO2bYwq7HZOQ5UNcdqqJdEWRUxFoAQucXAj48k=";
+  vendorHash = "sha256-kGLvstSkucM0tN5l+Vp78IP9EwDx62kukAiOwYD4Vfs=";
+
+  postPatch = ''
+    substituteInPlace go.mod --replace-fail 'go 1.25.5' 'go 1.25.4'
+  '';
 
   subPackages = [ "." ];
 
