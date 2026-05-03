From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-pkgs-forge: init at 0.4.0
Date: Sun, 03 May 2026 03:30:34 +0000
Message-ID: <516028.patch.caaeb6519c94@nixpkgs.nixlore.dev>
In-Reply-To: <516028@nixpkgs.nixlore.dev>
References: <516028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516028/commits/caaeb6519c946fcd91e948d70f43164875707dde
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-pkgs-forge/package.nix | 35 ++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-pkgs-forge/package.nix

diff --git a/pkgs/by-name/gi/git-pkgs-forge/package.nix b/pkgs/by-name/gi/git-pkgs-forge/package.nix
new file mode 100644
index 000000000000..3bb294fb02f3
--- /dev/null
+++ b/pkgs/by-name/gi/git-pkgs-forge/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "git-pkgs-forge";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "git-pkgs";
+    repo = "forge";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-z3T/FzY+9D1156kRuiTzPX1S6ZidYnuqUWFdP5pNtMg=";
+  };
+
+  vendorHash = "sha256-iJ3igNOEbuMaW++yoNVHX29RlGneuFySZ/dm1F9+jec=";
+
+  ldflags = [
+    "-s"
+    "-X github.com/git-pkgs/forge/internal/cli.Version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Go library and CLI for working with git forges";
+    mainProgram = "forge";
+    homepage = "https://github.com/git-pkgs/forge";
+    changelog = "https://github.com/git-pkgs/forge/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yamashitax ];
+  };
+})
