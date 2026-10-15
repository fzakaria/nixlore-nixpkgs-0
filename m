From: =?utf-8?q?=E5=B9=B3=E5=9F=8E=E4=B8=89=E9=83=8E?= <heizeisaburou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uxsm: init at 0.1.0
Date: Thu, 15 Oct 2026 01:32:11 +0000
Message-ID: <574216.patch.b9b0df34a8d5@nixpkgs.nixlore.dev>
In-Reply-To: <574216@nixpkgs.nixlore.dev>
References: <574216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574216/commits/b9b0df34a8d5c7b54cabed217b5afe09dcea5683
X-GitHub-Login: heizeisaburou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ux/uxsm/package.nix | 68 ++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ux/uxsm/package.nix

diff --git a/pkgs/by-name/ux/uxsm/package.nix b/pkgs/by-name/ux/uxsm/package.nix
new file mode 100644
index 000000000000..f4c41a4a8466
--- /dev/null
+++ b/pkgs/by-name/ux/uxsm/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "uxsm";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "heizeisaburou";
+    repo = "uxsm";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SW+j06+kVSxv4hPiVToMm2w5NSeea9dhVGa9dDJn5jw=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  # The test sets PATH=/usr/bin:/bin for the loader shell, so id, tr and env
+  # are not found in the sandbox.
+  checkFlags = [ "-skip=^TestRunLoader$" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # The units and the manual page are templates that the upstream Makefile
+  # fills in at install time; buildGoModule does not use the Makefile.
+  # Only some of the units call the binary, hence --replace-quiet there.
+  postInstall = ''
+    for f in data/systemd/user/*.in; do
+      unit=$out/lib/systemd/user/$(basename "$f" .in)
+      install -Dm644 "$f" "$unit"
+      substituteInPlace "$unit" --replace-quiet @BINDIR@ $out/bin
+    done
+
+    substitute data/man/uxsm.1.in uxsm.1 \
+      --replace-fail @BINDIR@ $out/bin \
+      --replace-fail @VERSION@ ${finalAttrs.version}
+    installManPage uxsm.1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "X11 session manager for systemd --user, the X11 counterpart of uwsm";
+    homepage = "https://github.com/heizeisaburou/uxsm";
+    changelog = "https://github.com/heizeisaburou/uxsm/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ heizeisaburou ];
+    mainProgram = "uxsm";
+    platforms = lib.platforms.linux;
+  };
+})
