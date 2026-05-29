From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stylelint-config-standard: init at 40.0.0
Date: Fri, 29 May 2026 14:43:47 +0000
Message-ID: <525605.patch.3f80a3bff851@nixpkgs.nixlore.dev>
In-Reply-To: <525605@nixpkgs.nixlore.dev>
References: <525605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525605/commits/3f80a3bff851edd2e0741c785c55016bb5fc524d
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stylelint-config-standard/package.nix  | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/st/stylelint-config-standard/package.nix

diff --git a/pkgs/by-name/st/stylelint-config-standard/package.nix b/pkgs/by-name/st/stylelint-config-standard/package.nix
new file mode 100644
index 000000000000..f052f293cd38
--- /dev/null
+++ b/pkgs/by-name/st/stylelint-config-standard/package.nix
@@ -0,0 +1,33 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+buildNpmPackage rec {
+  pname = "stylelint-config-standard";
+  version = "40.0.0";
+
+  src = fetchFromGitHub {
+    owner = "stylelint";
+    repo = "stylelint-config-standard";
+    tag = version;
+    hash = "sha256-tiT3m2v98kfKnzpTEyrapboawSFPbrrxWDilOKXDlrI=";
+  };
+
+  npmDepsHash = "sha256-IFqm0lJ3Pzr2qVBmGLIzi5PMqHN5pf4RkLAKGqMU5HQ=";
+
+  dontNpmBuild = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Standard shareable config for Stylelint";
+    mainProgram = "stylelint";
+    homepage = "https://github.com/stylelint/stylelint-config-standard";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ mib ];
+  };
+}
