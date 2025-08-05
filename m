From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dte: init at 1.11.1
Date: Tue, 05 Aug 2025 09:24:54 +0000
Message-ID: <431127.patch.ade672d6c77d@nixpkgs.nixlore.dev>
In-Reply-To: <431127@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127/commits/ade672d6c77da9e9b2617bd25a9babd7bf74adac
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dte/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/dt/dte/package.nix

diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
new file mode 100644
index 000000000000..69e815cc37cb
--- /dev/null
+++ b/pkgs/by-name/dt/dte/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dte";
+  version = "1.11.1";
+
+  src = fetchFromGitLab {
+    owner = "craigbarnes";
+    repo = "dte";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PG9yfRzJKXVKAg8ubIvX2Rj4nLO3dki7shP+zAa7nxo=";
+  };
+
+  installFlags = [ "DESTDIR=${placeholder "out"}" ];
+
+  postInstall = ''
+    mv $out/usr/local/* $out
+    rm -rf $out/usr
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "dte -V";
+    };
+  };
+
+  meta = {
+    description = "Small, configurable terminal text editor";
+    homepage = "https://gitlab.com/craigbarnes/dte";
+    changelog = "https://gitlab.com/craigbarnes/dte/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "dte";
+    platforms = lib.platforms.all;
+  };
+})
