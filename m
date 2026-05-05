From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent-metrics: 5.10.0 -> 5.12.2
Date: Tue, 05 May 2026 02:46:20 +0000
Message-ID: <516714.patch.ebfb435d2e2d@nixpkgs.nixlore.dev>
In-Reply-To: <516714@nixpkgs.nixlore.dev>
References: <516714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516714/commits/ebfb435d2e2d337e7576157be547fd6a85e22b83
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent-metrics/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
index 123bc6c5cc98..b3ca179f9280 100644
--- a/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent-metrics/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "buildkite-agent-metrics";
-  version = "5.10.0";
+  version = "5.12.2";
 
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "buildkite";
     repo = "buildkite-agent-metrics";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QE4IY1yU8X1zG+jf7eBWiSjN3HvDqr2Avhs3Bub+xB0=";
+    hash = "sha256-O/6YGxX7sJEaqmMMzOPxkiIWJs1VRa+tgZ2w8UjfoKk=";
   };
 
-  vendorHash = "sha256-r088XQKYx0D0OVfz/nqhWL0LLCf4X13WqYikJKlLr3c=";
+  vendorHash = "sha256-2os2V1iyw1k6XwX2wLz0abMnu+X5p+Aqau7ajC3JIRc=";
+
+  # This is a Google Cloud Function and is not needed for compiling the binary
+  excludedPackages = [ "./cloud_function" ];
 
   postInstall = ''
     mkdir -p $lambda/bin
