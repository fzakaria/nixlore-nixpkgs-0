From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-lovelace-modules: split out aliases
Date: Fri, 23 Oct 2026 11:14:03 +0000
Message-ID: <577766.patch.7021d3713fb1@nixpkgs.nixlore.dev>
In-Reply-To: <577766@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766/commits/7021d3713fb18cfb5253e6e35385c8a6394705c0
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/aliases.nix             |  7 +++++++
 pkgs/top-level/all-packages.nix                     | 13 +++++++++----
 2 files changed, 16 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix
new file mode 100644
index 000000000000..6d033f72a9d3
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix
@@ -0,0 +1,7 @@
+# Removed or renamed home-assistant custom lovelace modules
+
+_self: {
+  # keep-sorted start case=no numeric=yes block=yes
+
+  # keep-sorted end
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2863dfb8e605..dc939510d789 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6992,10 +6992,15 @@ with pkgs;
   home-assistant-custom-lovelace-modules = recurseIntoAttrs (
     lib.makeExtensible (
       self:
-      lib.packagesFromDirectoryRecursive {
-        inherit callPackage;
-        directory = ../servers/home-assistant/custom-lovelace-modules;
-      }
+      let
+        packages = lib.packagesFromDirectoryRecursive {
+          inherit callPackage;
+          directory = ../servers/home-assistant/custom-lovelace-modules;
+        };
+
+        aliases = import ../servers/home-assistant/custom-lovelace-modules/aliases.nix self;
+      in
+      packages // (lib.optionalAttrs config.allowAliases aliases)
     )
   );
 
