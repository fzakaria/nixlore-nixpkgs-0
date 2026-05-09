From: "Ra77a3l3-jar" <raffaelemeo77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgit: init at 0.0.11
Date: Sat, 09 May 2026 11:23:24 +0000
Message-ID: <518355.patch.0ad9a4ab5397@nixpkgs.nixlore.dev>
In-Reply-To: <518355@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355/commits/0ad9a4ab539769ec8575642b3c5bbdd515554785
X-GitHub-Login: Ra77a3l3-jar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgit/lock.json   | 15 +++++++++
 pkgs/by-name/pk/pkgit/package.nix | 54 +++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkgit/lock.json
 create mode 100644 pkgs/by-name/pk/pkgit/package.nix

diff --git a/pkgs/by-name/pk/pkgit/lock.json b/pkgs/by-name/pk/pkgit/lock.json
new file mode 100644
index 000000000000..605cd1f580e9
--- /dev/null
+++ b/pkgs/by-name/pk/pkgit/lock.json
@@ -0,0 +1,15 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "packages": [
+        "parsetoml"
+      ],
+      "ref": "v0.7.2",
+      "rev": "d297f5a81be2472905d367aa675dcbbca6e7a5d2",
+      "sha256": "0dax2bfzwygx4142qywib9n4z3h3cvvr5dy2h3jy35iizg16iqka",
+      "srcDir": "src",
+      "url": "https://github.com/NimParsers/parsetoml/archive/d297f5a81be2472905d367aa675dcbbca6e7a5d2.tar.gz"
+    }
+  ]
+}
diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
new file mode 100644
index 000000000000..a589aca6b333
--- /dev/null
+++ b/pkgs/by-name/pk/pkgit/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildNimPackage,
+  fetchFromGitHub,
+  git,
+  makeWrapper,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "pkgit";
+  version = "0.0.11";
+
+  src = fetchFromGitHub {
+    owner = "dacctal";
+    repo = "pkgit";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-k9egbZD7V2EdIQRTJ8kVic7pNvAvIln5O+ke1lciCT8=";
+  };
+
+  __structuredAttrs = true;
+
+  lockFile = ./lock.json;
+
+  # getAppFilename() returns .pkgit-wrapped after wrapProgram renames the binary,
+  # breaking ensureSu's sudo re-exec. paramStr(0) gives the full wrapper path.
+  postPatch = ''
+    substituteInPlace src/ensureSu.nim \
+      --replace-fail 'getAppFilename().extractFileName' 'paramStr(0)'
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/pkgit \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Unconventional package manager that compiles and installs packages directly from Git repositories";
+    homepage = "https://github.com/dacctal/pkgit";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ Ra77a3l3-jar ];
+    mainProgram = "pkgit";
+    platforms = lib.platforms.unix;
+  };
+})
