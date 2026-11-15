From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] macmon: 0.11.0 -> 0.12.0
Date: Sun, 15 Nov 2026 20:19:37 +0000
Message-ID: <588731.patch.0774cbc996b6@nixpkgs.nixlore.dev>
In-Reply-To: <588731@nixpkgs.nixlore.dev>
References: <588731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588731/commits/0774cbc996b66455b95af7346b065667f6779a3f
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macmon/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index 991e6914b007..a25ecd2ffce1 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -8,19 +8,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "macmon";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "macmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TWrT5NG8XW/C7rgKMw06s+Ynsvly6bM1s+ffcV19tgo=";
+    hash = "sha256-5Mzt4Lmo5VW4K7q/C1+XX7gueq8kN1V11tHmgF18jCk=";
   };
 
-  cargoHash = "sha256-H6CaEsLR1yXtMTU8m30P1nUSG2QidK+IaOwzn6zgRxk=";
+  cargoHash = "sha256-SlSMymT5c4OaXXcYMEfOnxn3GelEOznnFTi6ihTLqC4=";
 
   checkFlags = [
-    # Reads launchd through /bin/ps, which is unavailable in the sandbox
+    # Read launchd through /bin/ps, which is unavailable in the sandbox
+    "--skip=procs::tests::ps_rows_are_reused_until_the_next_run"
     "--skip=procs::tests::samples_current_process"
   ];
 
