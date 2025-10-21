From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] iroh: Split into multiple packages
Date: Tue, 21 Oct 2025 15:36:17 +0000
Message-ID: <454240.patch.79668142e50a@nixpkgs.nixlore.dev>
In-Reply-To: <454240@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240/commits/79668142e50ac6db608098334232ca6fc70c1095
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ir/iroh/iroh-dns-server.nix | 11 +++++
 pkgs/by-name/ir/iroh/iroh-relay.nix      | 12 ++++++
 pkgs/by-name/ir/iroh/irohPackage.nix     | 51 ++++++++++++++++++++++++
 pkgs/by-name/ir/iroh/package.nix         | 33 ---------------
 pkgs/top-level/all-packages.nix          |  3 ++
 5 files changed, 77 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/ir/iroh/iroh-dns-server.nix
 create mode 100644 pkgs/by-name/ir/iroh/iroh-relay.nix
 create mode 100644 pkgs/by-name/ir/iroh/irohPackage.nix
 delete mode 100644 pkgs/by-name/ir/iroh/package.nix

diff --git a/pkgs/by-name/ir/iroh/iroh-dns-server.nix b/pkgs/by-name/ir/iroh/iroh-dns-server.nix
new file mode 100644
index 000000000000..1ec08aab2ecf
--- /dev/null
+++ b/pkgs/by-name/ir/iroh/iroh-dns-server.nix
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
diff --git a/pkgs/by-name/ir/iroh/iroh-relay.nix b/pkgs/by-name/ir/iroh/iroh-relay.nix
new file mode 100644
index 000000000000..9043fbb8b1a8
--- /dev/null
+++ b/pkgs/by-name/ir/iroh/iroh-relay.nix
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
diff --git a/pkgs/by-name/ir/iroh/irohPackage.nix b/pkgs/by-name/ir/iroh/irohPackage.nix
new file mode 100644
index 000000000000..657e51ba5162
--- /dev/null
+++ b/pkgs/by-name/ir/iroh/irohPackage.nix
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
+    maintainers = with lib.maintainers; [ cameronfyfe ];
+    mainProgram = "iroh";
+  };
+})
diff --git a/pkgs/by-name/ir/iroh/package.nix b/pkgs/by-name/ir/iroh/package.nix
deleted file mode 100644
index 6f8774120eba..000000000000
--- a/pkgs/by-name/ir/iroh/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "iroh";
-  version = "0.93.2";
-
-  src = fetchFromGitHub {
-    owner = "n0-computer";
-    repo = "iroh";
-    rev = "v${version}";
-    hash = "sha256-IYuOo4dfTC7IfMkwFyjqFmOYjx87i84+ydyNxnSAfk4=";
-  };
-
-  cargoHash = "sha256-aR78AKfXRAePnOVO/Krx1WGcQgOIz3d+GDwfAoM10UQ=";
-
-  # Some tests require network access which is not available in nix build sandbox.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Efficient IPFS for the whole world right now";
-    homepage = "https://iroh.computer";
-    license = with licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with maintainers; [ cameronfyfe ];
-    mainProgram = "iroh";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c967d8f89074..e1d48117a845 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5065,6 +5065,9 @@ with pkgs;
     inherit (emacs.pkgs.melpaStablePackages) irony;
   };
 
+  iroh-relay = callPackage ../by-name/ir/iroh/iroh-relay.nix { };
+  iroh-dns-server = callPackage ../by-name/ir/iroh/iroh-dns-server.nix { };
+
   openjfx17 = openjfx;
   openjfx21 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "21"; };
   openjfx23 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "23"; };
