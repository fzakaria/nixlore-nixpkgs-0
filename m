From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.libfdt: Fix for dtc changes
Date: Wed, 08 Oct 2025 20:16:53 +0000
Message-ID: <450055.patch.15e4706ca565@nixpkgs.nixlore.dev>
In-Reply-To: <450055@nixpkgs.nixlore.dev>
References: <450055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450055/commits/15e4706ca56520d8779290a3e3f7468c7ad92329
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9cf17237c5b1..f93e37a5069c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8218,8 +8218,12 @@ self: super: with self; {
   libevdev = callPackage ../development/python-modules/libevdev { };
 
   libfdt = toPythonModule (
-    pkgs.dtc.override {
-      inherit python;
+    callPackage pkgs.dtc.override {
+      # Have to manually give it the correct
+      # meson or else it will provide the pythonPackages meson
+      # which doesn't have a setupHook
+      meson = pkgs.pkgsBuildHost.meson;
+      python3 = python;
       pythonSupport = true;
     }
   );
