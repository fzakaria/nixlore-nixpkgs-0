From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stylelint-config-recommended: init at 18.0.0
Date: Fri, 29 May 2026 14:43:46 +0000
Message-ID: <525605.patch.f1fd158d2109@nixpkgs.nixlore.dev>
In-Reply-To: <525605@nixpkgs.nixlore.dev>
References: <525605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525605/commits/f1fd158d21091b15d4d0f03677c257fecb1a8df7
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stylelint-config-recommended/package.nix  | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/st/stylelint-config-recommended/package.nix

diff --git a/pkgs/by-name/st/stylelint-config-recommended/package.nix b/pkgs/by-name/st/stylelint-config-recommended/package.nix
new file mode 100644
index 000000000000..6bea98134293
--- /dev/null
+++ b/pkgs/by-name/st/stylelint-config-recommended/package.nix
@@ -0,0 +1,33 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+buildNpmPackage rec {
+  pname = "stylelint-config-recommended";
+  version = "18.0.0";
+
+  src = fetchFromGitHub {
+    owner = "stylelint";
+    repo = "stylelint-config-recommended";
+    tag = version;
+    hash = "sha256-bwWPP5uVRQCqNd5SU4P0pXuqx7M/ccwSLaXTfxNb/Cg=";
+  };
+
+  npmDepsHash = "sha256-7DTZX95SWlYGyScerTzQjOcl/PcneoS/FxypAaLgY+s=";
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAtts = true;
+
+  meta = {
+    description = "Recommended shareable config for Stylelint";
+    mainProgram = "stylelint";
+    homepage = "https://github.com/stylelint/stylelint-config-recommended";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ mib ];
+  };
+}
