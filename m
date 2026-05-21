From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] by-name-overlay: use callSimplePackage if it exists
Date: Thu, 21 May 2026 17:50:09 +0000
Message-ID: <522741.patch.676025ddcc4b@nixpkgs.nixlore.dev>
In-Reply-To: <522741@nixpkgs.nixlore.dev>
References: <522741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522741/commits/676025ddcc4b81bcdc2bfb015be97b43c60cd5d8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/by-name-overlay.nix | 3 ++-
 pkgs/top-level/splice.nix          | 5 +++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index e6fe5b721556..6affbf6b83b3 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -49,6 +49,7 @@ self: super:
   # and whether it's defined by this file here or `all-packages.nix`.
   # TODO: This can be removed once `pkgs/by-name` can handle custom `callPackage` arguments without `all-packages.nix` (or any other way of achieving the same result).
   # Because at that point the code in ./stage.nix can be changed to not allow definitions in `all-packages.nix` to override ones from `pkgs/by-name` anymore and throw an error if that happens instead.
-  _internalCallByNamePackageFile = file: self.callPackage file { };
+  _internalCallByNamePackageFile =
+    if self ? callSimplePackage then self.callSimplePackage else file: self.callPackage file { };
 }
 // mapAttrs (name: self._internalCallByNamePackageFile) packageFiles
diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index e68815df0a51..28057143efeb 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -119,6 +119,11 @@ in
   # Use `newScope' for sets of packages in `pkgs' (see e.g. `gnome' below).
   callPackage = pkgs.newScope { };
 
+  # callPackage with more invariants (must be passed a filepath instead of a
+  # function, no injecting other args). Good for performance-critical places
+  # like the by-name-overlay
+  callSimplePackage = lib.customisation.callSimplePackageWith pkgsForCall;
+
   callPackages = lib.callPackagesWith pkgsForCall;
 
   newScope = extra: lib.callPackageWith (pkgsForCall // extra);
