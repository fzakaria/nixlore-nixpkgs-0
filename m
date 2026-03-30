From: "Kam" <hello@sourcey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sourcey: init at 3.6.5
Date: Mon, 30 Mar 2026 02:26:05 +0000
Message-ID: <504862.patch.54769f3399e8@nixpkgs.nixlore.dev>
In-Reply-To: <504862@nixpkgs.nixlore.dev>
References: <504862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504862/commits/54769f3399e81208ea1a6517bce984085d2ea9b9
X-GitHub-Login: auscaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcey/package.nix | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/so/sourcey/package.nix

diff --git a/pkgs/by-name/so/sourcey/package.nix b/pkgs/by-name/so/sourcey/package.nix
new file mode 100644
index 000000000000..361dd0df7952
--- /dev/null
+++ b/pkgs/by-name/so/sourcey/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "sourcey";
+  version = "3.6.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sourcey";
+    repo = "sourcey";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-l1MpeJKGlQfiLCtCNMlG6ZEDYYLTMIy+N9sddDkxKXc=";
+  };
+
+  npmDepsHash = "sha256-Wwa7//iSvBmLCogVqk8aAUX9kn9FZsndvX00JBoXI+0=";
+
+  npmDepsFetcherVersion = 2;
+
+  makeCacheWritable = true;
+
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open source documentation platform for OpenAPI specs and markdown";
+    homepage = "https://sourcey.com";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "sourcey";
+    maintainers = with lib.maintainers; [ auscaster ];
+  };
+})
