From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] internalallthethings: init at unstable-2025-11-27
Date: Sun, 14 Dec 2025 03:01:48 +0000
Message-ID: <470595.patch.156b475138d7@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/156b475138d7c9108ffd5d0d0c3472d605ff40ac
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/internalallthethings/mkdocs.patch      | 17 ++++++
 .../in/internalallthethings/package.nix       | 56 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/in/internalallthethings/mkdocs.patch
 create mode 100644 pkgs/by-name/in/internalallthethings/package.nix

diff --git a/pkgs/by-name/in/internalallthethings/mkdocs.patch b/pkgs/by-name/in/internalallthethings/mkdocs.patch
new file mode 100644
index 000000000000..e3e117f00018
--- /dev/null
+++ b/pkgs/by-name/in/internalallthethings/mkdocs.patch
@@ -0,0 +1,17 @@
+diff --git a/mkdocs.yml b/mkdocs.yml
+index 2f7f387..7ddfcf2 100644
+--- a/mkdocs.yml
++++ b/mkdocs.yml
+@@ -53,11 +53,6 @@ markdown_extensions:
+   - pymdownx.inlinehilite
+   - pymdownx.snippets
+   - attr_list
+-  - pymdownx.emoji:
+-      emoji_index: !!python/name:material.extensions.emoji.twemoji
+-      emoji_generator: !!python/name:material.extensions.emoji.to_svg
+ 
+ plugins:
+   - search
+-  - git-revision-date-localized
+-  - social
+\ No newline at end of file
diff --git a/pkgs/by-name/in/internalallthethings/package.nix b/pkgs/by-name/in/internalallthethings/package.nix
new file mode 100644
index 000000000000..2a0ea15a2d81
--- /dev/null
+++ b/pkgs/by-name/in/internalallthethings/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  python3Packages,
+}:
+let
+  inherit (python3Packages) mkdocs mkdocs-material;
+in
+stdenvNoCC.mkDerivation {
+  pname = "internalallthethings";
+  version = "0-unstable-2025-11-27";
+
+  src = fetchFromGitHub {
+    owner = "swisskyrepo";
+    repo = "InternalAllTheThings";
+    rev = "9a97b9d16e5f9834b4ef2276b6cd1b98a0748b6e";
+    hash = "sha256-NaQeRmO1JtKYZyTAhKXovDi7pZ9Zbu7Yi4iHORCU67A=";
+  };
+
+  patches = [ ./mkdocs.patch ];
+
+  nativeBuildInputs = [
+    mkdocs
+    mkdocs-material
+  ];
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  buildPhase = ''
+    mkdocs build
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $doc/share/internalallthethings
+    cp -r site/* $doc/share/internalallthethings
+
+    mkdir -p $out/share/internalallthethings
+    rm -r mkdocs.yml site
+    cp -r * $out/share/internalallthethings
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/swisskyrepo/InternalAllTheThings";
+    description = "Active Directory and Internal Pentest Cheatsheets";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ felbinger ];
+    platforms = mkdocs.meta.platforms;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
