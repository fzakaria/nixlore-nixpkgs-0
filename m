From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: add gawk to propagatedBuildInputs
Date: Sat, 07 Feb 2026 20:03:24 +0000
Message-ID: <488076.patch.65ec2b3e5a55@nixpkgs.nixlore.dev>
In-Reply-To: <488076@nixpkgs.nixlore.dev>
References: <488076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488076/commits/65ec2b3e5a55d127e6726a09547e477f154d3ea2
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index 4c4206a4f59c..7dd1eecaa8d9 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -5,6 +5,7 @@
   replaceVars,
   gobject-introspection,
   wrapGAppsHook3,
+  gawk,
   gtk3,
   getent,
   nixosTests,
@@ -72,7 +73,10 @@ python3Packages.buildPythonPackage rec {
 
   buildInputs = [ gtk3 ];
 
-  propagatedBuildInputs = [ getent ];
+  propagatedBuildInputs = [
+    getent
+    gawk
+  ];
 
   postInstall =
     # copy script manually
