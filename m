From: "yaaaarn" <30006414+yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kotofetch: init at 0.2.22
Date: Mon, 01 Jun 2026 21:14:31 +0000
Message-ID: <526870.patch.cad2211b6741@nixpkgs.nixlore.dev>
In-Reply-To: <526870@nixpkgs.nixlore.dev>
References: <526870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526870/commits/cad2211b674138cd22d9b21f539ec77834ab926d
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotofetch/package.nix | 33 +++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotofetch/package.nix

diff --git a/pkgs/by-name/ko/kotofetch/package.nix b/pkgs/by-name/ko/kotofetch/package.nix
new file mode 100644
index 000000000000..e8a25ccea7b0
--- /dev/null
+++ b/pkgs/by-name/ko/kotofetch/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "kotofetch";
+  version = "0.2.22";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hxpe-dev";
+    repo = "kotofetch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aY8HRKSHLQKjl4b7v5q3SeNMc+GJPnE2XVrEsl+nGR0=";
+  };
+
+  cargoHash = "sha256-r36x/I/RaIWFEoDYXf3edpLeqGvEyozhT4EuCTSEe/k=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Minimalist fetch tool for Japanese quotes";
+    mainProgram = "kotofetch";
+    homepage = "https://github.com/hxpe-dev/kotofetch";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yarn ];
+  };
+})
