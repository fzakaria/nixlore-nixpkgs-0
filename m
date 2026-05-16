From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazymake: init at 0.4.1
Date: Sat, 16 May 2026 07:21:08 +0000
Message-ID: <520735.patch.042e1bf0afbc@nixpkgs.nixlore.dev>
In-Reply-To: <520735@nixpkgs.nixlore.dev>
References: <520735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520735/commits/042e1bf0afbce176a62443e6ea2b41c4870b6ea2
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazymake/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/la/lazymake/package.nix

diff --git a/pkgs/by-name/la/lazymake/package.nix b/pkgs/by-name/la/lazymake/package.nix
new file mode 100644
index 000000000000..72f0427182a7
--- /dev/null
+++ b/pkgs/by-name/la/lazymake/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "lazymake";
+  version = "0.4.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rshelekhov";
+    repo = "lazymake";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8H12nfGI2ZMuPIwOCPEUJtW7xuTa/NYkktttpmOAm0U=";
+  };
+
+  vendorHash = "sha256-X/n7eoughxIP42JcLfifnbyqjYzRQBGsQvvCvFElotY=";
+
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TUI for Makefiles with interactive target selection, dependency visualization, and command safety analysis";
+    homepage = "https://github.com/rshelekhov/lazymake";
+    changelog = "https://github.com/rshelekhov/lazymake/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "lazymake";
+  };
+})
