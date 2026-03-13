From: "ReStranger" <restranger@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-websearch: init at 1.2.7
Date: Fri, 13 Mar 2026 21:50:54 +0000
Message-ID: <499687.patch.b5bc87500557@nixpkgs.nixlore.dev>
In-Reply-To: <499687@nixpkgs.nixlore.dev>
References: <499687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499687/commits/b5bc87500557f9f3af6a8374a0946483e8132bbc
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: ReStranger <restranger@disroot.org>
---
 pkgs/by-name/op/open-websearch/package.nix | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/op/open-websearch/package.nix

diff --git a/pkgs/by-name/op/open-websearch/package.nix b/pkgs/by-name/op/open-websearch/package.nix
new file mode 100644
index 000000000000..cd31a340d163
--- /dev/null
+++ b/pkgs/by-name/op/open-websearch/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "open-websearch";
+  version = "1.2.7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Aas-ee";
+    repo = "open-webSearch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ko216HwLEFhVOsyOBTDZNK0MfXL55OFrIM7RR1BRJJM=";
+  };
+
+  npmDepsHash = "sha256-yhWFDXEPvm7HWFOiO3X1YRFYpAT0QeZJuFt65yxu+E0=";
+
+  meta = {
+    description = "Web search MCP server";
+    homepage = "https://github.com/Aas-ee/open-webSearch";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ ReStranger ];
+    mainProgram = "open-websearch";
+  };
+})
