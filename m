From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-dash: 4.16.2 -> 4.17.0
Date: Sun, 05 Oct 2025 15:44:24 +0000
Message-ID: <448891.patch.8d4e97cd35f6@nixpkgs.nixlore.dev>
In-Reply-To: <448891@nixpkgs.nixlore.dev>
References: <448891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448891/commits/8d4e97cd35f6a9375c727c51ed48049f9e271958
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-dash/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-dash/package.nix b/pkgs/by-name/gh/gh-dash/package.nix
index e56a7c2f369c..40dbd6c8c9c3 100644
--- a/pkgs/by-name/gh/gh-dash/package.nix
+++ b/pkgs/by-name/gh/gh-dash/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "gh-dash";
-  version = "4.16.2";
+  version = "4.17.0";
 
   src = fetchFromGitHub {
     owner = "dlvhdr";
     repo = "gh-dash";
     rev = "v${version}";
-    hash = "sha256-LMKY7UpJtCrlMaui+fllc6mwVYQyVkuIM8bb6fop1Bc=";
+    hash = "sha256-uQc5s5CLR5uKieD1+YMzahKNBqsddLwX+CTThzWPnwY=";
   };
 
-  vendorHash = "sha256-AeDGtEh+8sAczm0hBebvMdK/vTDzQsSXcB0xIYcQd8o=";
+  vendorHash = "sha256-IsEz6hA8jnWP+2ELkZ6V5Y0/rpTz1tAzaYJvzgPQQCo=";
 
   ldflags = [
     "-s"
@@ -25,6 +25,11 @@ buildGoModule rec {
     "-X github.com/dlvhdr/gh-dash/v4/cmd.Version=${version}"
   ];
 
+  checkFlags = [
+    # requires network
+    "-skip=TestFullOutput"
+  ];
+
   passthru.tests = {
     version = testers.testVersion { package = gh-dash; };
   };
