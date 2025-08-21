From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/31] tubekit: move to by-name
Date: Thu, 21 Aug 2025 08:33:59 +0000
Message-ID: <435514.patch.fc65db9a30de@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/fc65db9a30de55a6d8defbde6e8d681900f41496
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/tubekit/default.nix    | 28 -------------------
 .../networking/cluster/tubekit/wrapper.nix    | 18 ------------
 pkgs/by-name/tu/tubekit-unwrapped/package.nix | 28 +++++++++++++++++++
 pkgs/by-name/tu/tubekit/package.nix           | 18 ++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ---
 5 files changed, 46 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/tubekit/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/tubekit/wrapper.nix
 create mode 100644 pkgs/by-name/tu/tubekit-unwrapped/package.nix
 create mode 100644 pkgs/by-name/tu/tubekit/package.nix

diff --git a/pkgs/applications/networking/cluster/tubekit/default.nix b/pkgs/applications/networking/cluster/tubekit/default.nix
deleted file mode 100644
index 7a20bfe64543..000000000000
--- a/pkgs/applications/networking/cluster/tubekit/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "tubekit";
-  version = "5";
-
-  src = fetchFromGitHub {
-    owner = "reconquest";
-    repo = "tubekit";
-    tag = "v${version}";
-    hash = "sha256-fUe5bMFF569A9Xdx3bfQH2DzbQDRfZ+ewlDL+gK2gWw=";
-  };
-
-  vendorHash = "sha256-qAmkUV5l5g8/w8ZTYFGYvd9I8NUk8rMYjutenHvTRnw=";
-
-  meta = with lib; {
-    description = "Kubectl alternative with quick context switching";
-    mainProgram = "tubectl";
-    homepage = "https://github.com/reconquest/tubekit";
-    license = licenses.mit;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ farcaller ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/tubekit/wrapper.nix b/pkgs/applications/networking/cluster/tubekit/wrapper.nix
deleted file mode 100644
index 2475697e2078..000000000000
--- a/pkgs/applications/networking/cluster/tubekit/wrapper.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  runCommand,
-  makeWrapper,
-  tubekit-unwrapped,
-  pname ? "tubekit",
-  version ? tubekit-unwrapped.version,
-  kubectl,
-}:
-runCommand "${pname}-${version}"
-  {
-    inherit pname version;
-    inherit (tubekit-unwrapped) src meta;
-    nativeBuildInputs = [ makeWrapper ];
-  }
-  ''
-    mkdir -p $out/bin
-    makeWrapper ${tubekit-unwrapped}/bin/tubectl $out/bin/tubectl --set-default TUBEKIT_KUBECTL ${kubectl}/bin/kubectl
-  ''
diff --git a/pkgs/by-name/tu/tubekit-unwrapped/package.nix b/pkgs/by-name/tu/tubekit-unwrapped/package.nix
new file mode 100644
index 000000000000..7a20bfe64543
--- /dev/null
+++ b/pkgs/by-name/tu/tubekit-unwrapped/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "tubekit";
+  version = "5";
+
+  src = fetchFromGitHub {
+    owner = "reconquest";
+    repo = "tubekit";
+    tag = "v${version}";
+    hash = "sha256-fUe5bMFF569A9Xdx3bfQH2DzbQDRfZ+ewlDL+gK2gWw=";
+  };
+
+  vendorHash = "sha256-qAmkUV5l5g8/w8ZTYFGYvd9I8NUk8rMYjutenHvTRnw=";
+
+  meta = with lib; {
+    description = "Kubectl alternative with quick context switching";
+    mainProgram = "tubectl";
+    homepage = "https://github.com/reconquest/tubekit";
+    license = licenses.mit;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ farcaller ];
+  };
+}
diff --git a/pkgs/by-name/tu/tubekit/package.nix b/pkgs/by-name/tu/tubekit/package.nix
new file mode 100644
index 000000000000..2475697e2078
--- /dev/null
+++ b/pkgs/by-name/tu/tubekit/package.nix
@@ -0,0 +1,18 @@
+{
+  runCommand,
+  makeWrapper,
+  tubekit-unwrapped,
+  pname ? "tubekit",
+  version ? tubekit-unwrapped.version,
+  kubectl,
+}:
+runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+    inherit (tubekit-unwrapped) src meta;
+    nativeBuildInputs = [ makeWrapper ];
+  }
+  ''
+    mkdir -p $out/bin
+    makeWrapper ${tubekit-unwrapped}/bin/tubectl $out/bin/tubectl --set-default TUBEKIT_KUBECTL ${kubectl}/bin/kubectl
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0fcc3dcd6c43..787d49ac5feb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16026,10 +16026,6 @@ with pkgs;
 
   tidal-dl = python3Packages.callPackage ../tools/audio/tidal-dl { };
 
-  tubekit = callPackage ../applications/networking/cluster/tubekit/wrapper.nix { };
-
-  tubekit-unwrapped = callPackage ../applications/networking/cluster/tubekit { };
-
   duden = python3Packages.toPythonApplication python3Packages.duden;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
