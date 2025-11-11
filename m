From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: 0.27.0 -> 0.27.1
Date: Tue, 11 Nov 2025 20:06:59 +0000
Message-ID: <460754.patch.4218d72c84a8@nixpkgs.nixlore.dev>
In-Reply-To: <460754@nixpkgs.nixlore.dev>
References: <460754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460754/commits/4218d72c84a88a9e3799ea5a9addf17ca6ed615b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headscale/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/he/headscale/package.nix b/pkgs/by-name/he/headscale/package.nix
index 30ed1bda6506..cdb39fb69975 100644
--- a/pkgs/by-name/he/headscale/package.nix
+++ b/pkgs/by-name/he/headscale/package.nix
@@ -11,24 +11,24 @@
 }:
 buildGoModule rec {
   pname = "headscale";
-  version = "0.27.0";
+  version = "0.27.1";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
     tag = "v${version}";
-    hash = "sha256-bWY12OW2gc5m6xdEJYh6xBixUMKYRuSBH4lCkcToL04=";
+    hash = "sha256-eMqGJL+dxBThtW+0uMvnP5n2gk2kwOao6SukA38OMOE=";
   };
 
-  vendorHash = "sha256-GUIzlPRsyEq1uSTzRNds9p1uVu4pTeH5PAxrJ5Njhis=";
+  postPatch = ''
+    substituteInPlace hscontrol/types/version.go \
+      --replace-fail 'Version:   "dev"' 'Version: "${version}"' \
+      --replace-fail 'Commit:    "unknown"' 'Commit: "${src.tag}"'
+  '';
 
-  subPackages = [ "cmd/headscale" ];
+  vendorHash = "sha256-VOi4PGZ8I+2MiwtzxpKc/4smsL5KcH/pHVkjJfAFPJ0=";
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/juanfont/headscale/cmd/headscale/cli.Version=v${version}"
-  ];
+  subPackages = [ "cmd/headscale" ];
 
   nativeBuildInputs = [ installShellFiles ];
 
