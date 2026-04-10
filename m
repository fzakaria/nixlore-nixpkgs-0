From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clavy: init at 0.1.0
Date: Fri, 10 Apr 2026 15:22:26 +0000
Message-ID: <508647.patch.ca413ddda0a6@nixpkgs.nixlore.dev>
In-Reply-To: <508647@nixpkgs.nixlore.dev>
References: <508647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508647/commits/ca413ddda0a690e4c68c2cf5ae968195ead8e506
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clavy/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cl/clavy/package.nix

diff --git a/pkgs/by-name/cl/clavy/package.nix b/pkgs/by-name/cl/clavy/package.nix
new file mode 100644
index 000000000000..5ed19614508a
--- /dev/null
+++ b/pkgs/by-name/cl/clavy/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "clavy";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "rami3l";
+    repo = "clavy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2GDZKvIHhsAUUXRIU6Ql6TF1tGY6wNNeekZRStbux3o=";
+  };
+
+  cargoHash = "sha256-qfL4RIaznfiucYf7qhu3PH0acqNI32uZW77BlvqYHqY=";
+
+  nativeBuildInputs = [
+    git # Git2 support
+  ];
+
+  meta = {
+    description = "Input source switching daemon for macOS";
+    longDescription = ''
+      clavy (formerly claveilleur) is a simple input source switching daemon for macOS.
+      Inspired by a native Windows functionality, clavy can automatically switch the
+      current input source for you according to the current application (rather than
+      the current document). This is especially useful for polyglot users who often
+      need to switch between languages depending on the application they are using.
+    '';
+    homepage = "https://github.com/rami3l/clavy";
+    changelog = "https://github.com/rami3l/clavy/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "clavy";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.darwin;
+  };
+})
