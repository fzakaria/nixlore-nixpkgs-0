From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] top-level/by-name-overlay: set meta.position
Date: Mon, 09 Mar 2026 20:38:10 +0000
Message-ID: <498346.patch.88058c478888@nixpkgs.nixlore.dev>
In-Reply-To: <498346@nixpkgs.nixlore.dev>
References: <498346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498346/commits/88058c478888ae7a3988bbb9a23b829186f31062
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..9658020244ab 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -49,6 +49,17 @@ self: super:
   # and whether it's defined by this file here or `all-packages.nix`.
   # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = file: self.callPackage file { };
+  _internalCallByNamePackageFile =
+    file:
+    (self.callPackage file { })
+    # Ensure that even a package that is a simple override of another package
+    # has a position that points to its own file.
+    .overrideAttrs
+      {
+        pos = {
+          file = toString file;
+          line = 1;
+        };
+      };
 }
 // mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
