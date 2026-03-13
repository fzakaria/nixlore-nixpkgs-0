From: "Steve Purcell" <steve@sanityinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstk: init at 0.5.7
Date: Fri, 13 Mar 2026 08:18:29 +0000
Message-ID: <499495.patch.2cc910e4005c@nixpkgs.nixlore.dev>
In-Reply-To: <499495@nixpkgs.nixlore.dev>
References: <499495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499495/commits/2cc910e4005c537d1b056435fbbe0222ba05c4bb
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstk/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ls/lstk/package.nix

diff --git a/pkgs/by-name/ls/lstk/package.nix b/pkgs/by-name/ls/lstk/package.nix
new file mode 100644
index 000000000000..9b5a4c84e820
--- /dev/null
+++ b/pkgs/by-name/ls/lstk/package.nix
@@ -0,0 +1,42 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  lib,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "lstk";
+  version = "0.5.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "localstack";
+    repo = "lstk";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-HWkCDnbg/D2zX3rdvmFTdKrx03SO6FaiA/Pzj0f4hlA=";
+  };
+
+  vendorHash = "sha256-rEcVtSFnBQ+3bbU5pjbCXEJZo89+lL/1HJG9bCn8OSE=";
+
+  excludedPackages = "test/integration";
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command line interface for LocalStack";
+    mainProgram = "lstk";
+    homepage = "https://github.com/localstack/lstk";
+    changelog = "https://github.com/localstack/lstk/releases/tag/v${finalAttrs.version}";
+    longDescription = ''
+      lstk is a command-line interface for LocalStack built in Go with a modern
+      terminal Ul, and native CLI experience for managing and interacting with
+      LocalStack deployments.
+    '';
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ purcell ];
+    platforms = lib.platforms.unix;
+  };
+})
