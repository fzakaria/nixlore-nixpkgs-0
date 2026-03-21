From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivy: add warning for version bumps
Date: Sat, 21 Mar 2026 00:34:18 +0000
Message-ID: <501803.patch.f9343ec8791f@nixpkgs.nixlore.dev>
In-Reply-To: <501803@nixpkgs.nixlore.dev>
References: <501803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501803/commits/f9343ec8791fb1af057b93c6c7bf46286a97124a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trivy/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trivy/package.nix b/pkgs/by-name/tr/trivy/package.nix
index c93a71bf04fa..38423c3c63a6 100644
--- a/pkgs/by-name/tr/trivy/package.nix
+++ b/pkgs/by-name/tr/trivy/package.nix
@@ -10,7 +10,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "trivy";
-  version = "0.69.3";
+  # As of March 2026, trivy has made compromised releases twice.
+  # At a minimum, before updating, check the diff of this package, and of all
+  # dependencies/GitHub Actions changes, carefully.
+  # Also read about how the previous compromises occurred, and ensure
+  # that the signs present then are not present now.
+  # Finally, weigh the risk of a compromised release against the expected
+  # benefit of the update, and consider the possibility of not updating.
+  version = "0.69.3"; # Did you read the comment?
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
