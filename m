From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgx: init at 0.7.0
Date: Sat, 21 Mar 2026 08:15:44 +0000
Message-ID: <501880.patch.026bbd916e70@nixpkgs.nixlore.dev>
In-Reply-To: <501880@nixpkgs.nixlore.dev>
References: <501880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501880/commits/026bbd916e7056ec473c20215c323c2eb53d47d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 944b56a0a4eea57f2571e9df057f66d40ca8b576)
---
 pkgs/by-name/rg/rgx/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/rg/rgx/package.nix

diff --git a/pkgs/by-name/rg/rgx/package.nix b/pkgs/by-name/rg/rgx/package.nix
new file mode 100644
index 000000000000..dd5d3e4ca122
--- /dev/null
+++ b/pkgs/by-name/rg/rgx/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rgx";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "brevity1swos";
+    repo = "rgx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yb0ZjITRTmYZYW4OAYlxtuZRmW4yeOMNEqnexLa6TXo=";
+  };
+
+  cargoHash = "sha256-i1+ZRUFw+EXbs7MRhoFvgz622eH05XZvEiyjYMY9RYM=";
+
+  meta = {
+    homepage = "https://github.com/brevity1swos/rgx";
+    description = "Terminal regex tester with real-time matching and multi-engine support";
+    changelog = "https://github.com/brevity1swos/rgx/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with lib.maintainers; [ Cameo007 ];
+    mainProgram = "rgx";
+  };
+})
