From: =?utf-8?q?Kristoffer_Plagborg_Bak_S=C3=B8rensen?= <kristoffer.plagborgbak.soerensen@beumer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretty-make: init at 0.7.0
Date: Tue, 12 May 2026 13:47:58 +0000
Message-ID: <519436.patch.8d06c9858225@nixpkgs.nixlore.dev>
In-Reply-To: <519436@nixpkgs.nixlore.dev>
References: <519436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519436/commits/8d06c98582251f34ea1f8635d5b131402c8d5c18
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretty-make/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretty-make/package.nix

diff --git a/pkgs/by-name/pr/pretty-make/package.nix b/pkgs/by-name/pr/pretty-make/package.nix
new file mode 100644
index 000000000000..9927e6b83b56
--- /dev/null
+++ b/pkgs/by-name/pr/pretty-make/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pretty-make";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "awea";
+    repo = "pretty-make";
+    tag = finalAttrs.version;
+    hash = "sha256-hk2Z9bWnBUZP2wXADpCX9KUIE8zbUcW2hTP1a4VKTEM=";
+  };
+
+  cargoHash = "sha256-8pGXDqAokeD+lu8Ve2+nXcZ+DGQq+gzTeZK1qnYBC+k=";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Parse a Makefile to produce a pretty help";
+    homepage = "https://github.com/awea/pretty-make";
+    changelog = "https://github.com/Awea/pretty-make/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "pretty-make";
+  };
+})
