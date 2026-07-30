From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipaste: 2.4.0 -> 2.4.1
Date: Thu, 30 Jul 2026 07:04:33 +0000
Message-ID: <547324.patch.932a21ff2e46@nixpkgs.nixlore.dev>
In-Reply-To: <547324@nixpkgs.nixlore.dev>
References: <547324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547324/commits/932a21ff2e46c6bb706b622055ada9c953dc8633
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipaste/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clipaste/package.nix b/pkgs/by-name/cl/clipaste/package.nix
index 6ba9af4fa198..d74ceabc8af1 100644
--- a/pkgs/by-name/cl/clipaste/package.nix
+++ b/pkgs/by-name/cl/clipaste/package.nix
@@ -2,29 +2,40 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
   testers,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clipaste";
-  version = "2.4.0";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "hqhq1025";
     repo = "clipaste";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MNrhOvdyYs99Z6Wwf2X+xCNRzc6erpLpFB/GHBJRhrg=";
+    hash = "sha256-4I/37f2iEQA9oqEhcXAo4lwZKtZuCt5MaL4v4OYpdc0=";
   };
 
-  cargoHash = "sha256-QrUR3xHZ/1FFkBYt5qxi0mNVTvEaWBcLSjp6OnzR9GY=";
+  cargoHash = "sha256-14EbKpzAUlnP+rzEWk3e8CYkAtw36exDfDFTK1HFsr8=";
 
   strictDeps = true;
   __structuredAttrs = true;
 
+  checkFlags = [
+    # Runs the generated bash script in a simulated remote environment
+    # (PATH=/usr/bin:/bin:...).  In the Nix sandbox standard tools like `grep`
+    # are not available at those paths — syntax check and content assertions
+    # already cover correctness.
+    "--skip"
+    "ssh_setup::tests::remote_script_run_installs_into_empty_home"
+  ];
+
   passthru = {
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
     };
+    updateScript = nix-update-script { };
   };
 
   meta = {
