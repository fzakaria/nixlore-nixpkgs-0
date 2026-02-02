From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] tang: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:07 +0000
Message-ID: <486114.patch.9625797417b1@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/9625797417b1d3eeac120c3a5e26dc9b62659afb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ta/tang/package.nix | 77 ++++++++++++++++++++++++++++++++
 pkgs/servers/tang/default.nix    | 77 --------------------------------
 pkgs/top-level/all-packages.nix  |  4 --
 3 files changed, 77 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/ta/tang/package.nix
 delete mode 100644 pkgs/servers/tang/default.nix

diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
new file mode 100644
index 000000000000..97deec22126b
--- /dev/null
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  asciidoc-full,
+  jansson,
+  jose,
+  http-parser,
+  systemd,
+  meson,
+  ninja,
+  makeWrapper,
+  testers,
+  tang,
+  gitUpdater,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tang";
+  version = "15";
+
+  src = fetchFromGitHub {
+    owner = "latchset";
+    repo = "tang";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nlC2hdNzQZrfirjS2gX4oFp2OD1OdxmLsN03hfxD3ug=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc-full
+    meson
+    ninja
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    jansson
+    jose
+    http-parser
+    systemd
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/tang-show-keys --prefix PATH ":" ${lib.makeBinPath [ jose ]}
+    wrapProgram $out/libexec/tangd-keygen --prefix PATH ":" ${lib.makeBinPath [ jose ]}
+    wrapProgram $out/libexec/tangd-rotate-keys --prefix PATH ":" ${lib.makeBinPath [ jose ]}
+  '';
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) tang;
+      version = testers.testVersion {
+        package = tang;
+        command = "${tang}/libexec/tangd --version";
+        version = "tangd ${finalAttrs.version}";
+      };
+    };
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Server for binding data to network presence";
+    homepage = "https://github.com/latchset/tang";
+    changelog = "https://github.com/latchset/tang/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ fpletz ];
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "tangd";
+  };
+})
diff --git a/pkgs/servers/tang/default.nix b/pkgs/servers/tang/default.nix
deleted file mode 100644
index 76b95aa942e8..000000000000
--- a/pkgs/servers/tang/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  asciidoc,
-  jansson,
-  jose,
-  http-parser,
-  systemd,
-  meson,
-  ninja,
-  makeWrapper,
-  testers,
-  tang,
-  gitUpdater,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tang";
-  version = "15";
-
-  src = fetchFromGitHub {
-    owner = "latchset";
-    repo = "tang";
-    tag = "v${version}";
-    hash = "sha256-nlC2hdNzQZrfirjS2gX4oFp2OD1OdxmLsN03hfxD3ug=";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    meson
-    ninja
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs = [
-    jansson
-    jose
-    http-parser
-    systemd
-  ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/tang-show-keys --prefix PATH ":" ${lib.makeBinPath [ jose ]}
-    wrapProgram $out/libexec/tangd-keygen --prefix PATH ":" ${lib.makeBinPath [ jose ]}
-    wrapProgram $out/libexec/tangd-rotate-keys --prefix PATH ":" ${lib.makeBinPath [ jose ]}
-  '';
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) tang;
-      version = testers.testVersion {
-        package = tang;
-        command = "${tang}/libexec/tangd --version";
-        version = "tangd ${version}";
-      };
-    };
-    updateScript = gitUpdater { };
-  };
-
-  meta = {
-    description = "Server for binding data to network presence";
-    homepage = "https://github.com/latchset/tang";
-    changelog = "https://github.com/latchset/tang/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ fpletz ];
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "tangd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3f9bb405ebb..e157ea943269 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8511,10 +8511,6 @@ with pkgs;
     msVarsTemplate = stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64;
   };
 
-  tang = callPackage ../servers/tang {
-    asciidoc = asciidoc-full;
-  };
-
   inherit (import ../servers/sql/postgresql pkgs)
     postgresqlVersions
     postgresqlJitVersions
