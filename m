From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] squash! iroh: Split into multiple packages
Date: Tue, 21 Oct 2025 15:36:19 +0000
Message-ID: <454240.patch.24821f79c9bf@nixpkgs.nixlore.dev>
In-Reply-To: <454240@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240/commits/24821f79c9bf2b60d6ffb677c99e353148647c1a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because by-name is not applicable anymore here, we move the package to
tools/networking instead.
---
 pkgs/by-name/ir/iroh/iroh-dns-server.nix      | 11 ----
 pkgs/by-name/ir/iroh/iroh-relay.nix           | 12 -----
 pkgs/by-name/ir/iroh/irohPackage.nix          | 51 -------------------
 .../tools/networking/iroh/iroh-dns-server.nix | 11 ++++
 pkgs/tools/networking/iroh/iroh-relay.nix     | 12 +++++
 pkgs/tools/networking/iroh/irohPackage.nix    | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 7 files changed, 76 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/by-name/ir/iroh/iroh-dns-server.nix
 delete mode 100644 pkgs/by-name/ir/iroh/iroh-relay.nix
 delete mode 100644 pkgs/by-name/ir/iroh/irohPackage.nix
 create mode 100644 pkgs/tools/networking/iroh/iroh-dns-server.nix
 create mode 100644 pkgs/tools/networking/iroh/iroh-relay.nix
 create mode 100644 pkgs/tools/networking/iroh/irohPackage.nix

diff --git a/pkgs/by-name/ir/iroh/iroh-dns-server.nix b/pkgs/by-name/ir/iroh/iroh-dns-server.nix
deleted file mode 100644
index 1ec08aab2ecf..000000000000
--- a/pkgs/by-name/ir/iroh/iroh-dns-server.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  callPackage,
-  ...
-}:
-
-let
-  mkIrohPackage = callPackage ./irohPackage.nix { };
-in
-mkIrohPackage {
-  targetBinary = "iroh-dns-server";
-}
diff --git a/pkgs/by-name/ir/iroh/iroh-relay.nix b/pkgs/by-name/ir/iroh/iroh-relay.nix
deleted file mode 100644
index 9043fbb8b1a8..000000000000
--- a/pkgs/by-name/ir/iroh/iroh-relay.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  callPackage,
-  ...
-}:
-
-let
-  mkIrohPackage = callPackage ./irohPackage.nix { };
-in
-mkIrohPackage {
-  features = [ "server" ];
-  targetBinary = "iroh-relay";
-}
diff --git a/pkgs/by-name/ir/iroh/irohPackage.nix b/pkgs/by-name/ir/iroh/irohPackage.nix
deleted file mode 100644
index 58495cbe53f8..000000000000
--- a/pkgs/by-name/ir/iroh/irohPackage.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-{
-  features ? [ ],
-  targetBinary ? null,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "iroh";
-  version = "0.93.2";
-
-  src = fetchFromGitHub {
-    owner = "n0-computer";
-    repo = "iroh";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-IYuOo4dfTC7IfMkwFyjqFmOYjx87i84+ydyNxnSAfk4=";
-  };
-
-  cargoHash = "sha256-aR78AKfXRAePnOVO/Krx1WGcQgOIz3d+GDwfAoM10UQ=";
-
-  # Some tests require network access which is not available in nix build sandbox.
-  doCheck = false;
-
-  cargoBuildFlags =
-    let
-      featureFlag = lib.optionals (features != [ ]) (
-        "--features ${(lib.strings.concatStringsSep "," features)}"
-      );
-
-      binaryFlag = lib.optionals (!isNull targetBinary) ("--bin ${targetBinary}");
-    in
-    [
-      featureFlag
-      binaryFlag
-    ];
-
-  meta = {
-    description = "Efficient IPFS for the whole world right now";
-    homepage = "https://iroh.computer";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with lib.maintainers; [ cameronfyfe matthiasbeyer ];
-    mainProgram = "iroh";
-  };
-})
diff --git a/pkgs/tools/networking/iroh/iroh-dns-server.nix b/pkgs/tools/networking/iroh/iroh-dns-server.nix
new file mode 100644
index 000000000000..1ec08aab2ecf
--- /dev/null
+++ b/pkgs/tools/networking/iroh/iroh-dns-server.nix
@@ -0,0 +1,11 @@
+{
+  callPackage,
+  ...
+}:
+
+let
+  mkIrohPackage = callPackage ./irohPackage.nix { };
+in
+mkIrohPackage {
+  targetBinary = "iroh-dns-server";
+}
diff --git a/pkgs/tools/networking/iroh/iroh-relay.nix b/pkgs/tools/networking/iroh/iroh-relay.nix
new file mode 100644
index 000000000000..9043fbb8b1a8
--- /dev/null
+++ b/pkgs/tools/networking/iroh/iroh-relay.nix
@@ -0,0 +1,12 @@
+{
+  callPackage,
+  ...
+}:
+
+let
+  mkIrohPackage = callPackage ./irohPackage.nix { };
+in
+mkIrohPackage {
+  features = [ "server" ];
+  targetBinary = "iroh-relay";
+}
diff --git a/pkgs/tools/networking/iroh/irohPackage.nix b/pkgs/tools/networking/iroh/irohPackage.nix
new file mode 100644
index 000000000000..58495cbe53f8
--- /dev/null
+++ b/pkgs/tools/networking/iroh/irohPackage.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+{
+  features ? [ ],
+  targetBinary ? null,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "iroh";
+  version = "0.93.2";
+
+  src = fetchFromGitHub {
+    owner = "n0-computer";
+    repo = "iroh";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IYuOo4dfTC7IfMkwFyjqFmOYjx87i84+ydyNxnSAfk4=";
+  };
+
+  cargoHash = "sha256-aR78AKfXRAePnOVO/Krx1WGcQgOIz3d+GDwfAoM10UQ=";
+
+  # Some tests require network access which is not available in nix build sandbox.
+  doCheck = false;
+
+  cargoBuildFlags =
+    let
+      featureFlag = lib.optionals (features != [ ]) (
+        "--features ${(lib.strings.concatStringsSep "," features)}"
+      );
+
+      binaryFlag = lib.optionals (!isNull targetBinary) ("--bin ${targetBinary}");
+    in
+    [
+      featureFlag
+      binaryFlag
+    ];
+
+  meta = {
+    description = "Efficient IPFS for the whole world right now";
+    homepage = "https://iroh.computer";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ cameronfyfe matthiasbeyer ];
+    mainProgram = "iroh";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1d48117a845..ef9d7ed81fe3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5065,8 +5065,8 @@ with pkgs;
     inherit (emacs.pkgs.melpaStablePackages) irony;
   };
 
-  iroh-relay = callPackage ../by-name/ir/iroh/iroh-relay.nix { };
-  iroh-dns-server = callPackage ../by-name/ir/iroh/iroh-dns-server.nix { };
+  iroh-relay = callPackage ../tools/networking/iroh/iroh-relay.nix { };
+  iroh-dns-server = callPackage ../tools/networking/iroh/iroh-dns-server.nix { };
 
   openjfx17 = openjfx;
   openjfx21 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "21"; };
