From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ryuldn-web: init at 0-unstable-2025-11-05
Date: Tue, 04 Nov 2025 23:03:25 +0000
Message-ID: <458646.patch.9105877e62d7@nixpkgs.nixlore.dev>
In-Reply-To: <458646@nixpkgs.nixlore.dev>
References: <458646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458646/commits/9105877e62d786bc6ecda3231d5e172ea47bd20e
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryuldn-web/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ry/ryuldn-web/package.nix

diff --git a/pkgs/by-name/ry/ryuldn-web/package.nix b/pkgs/by-name/ry/ryuldn-web/package.nix
new file mode 100644
index 000000000000..fcd6cca2c2f1
--- /dev/null
+++ b/pkgs/by-name/ry/ryuldn-web/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitLab,
+  nodejs,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "ryuldn-web";
+  version = "0-unstable-2025-11-05";
+
+  src = fetchFromGitLab {
+    domain = "git.ryujinx.app";
+    owner = "Ryubing";
+    repo = "ldnweb";
+    rev = "af8fd6a09b7a4edc34a6bab803e980b7c28093a5";
+    hash = "sha256-KNAeNoj0R6D7kWYvzyRs5vOfDrIAJPlYWjLJEJXwTEE=";
+  };
+
+  npmDepsHash = "sha256-fqvUE5/M2VyIL5CyDEuUGye27e9fJJImMYL1wwZNFPg=";
+
+  postPatch = ''
+    substituteInPlace src/titleIdManager.ts \
+      --replace-fail "this.filePath = \`\''${dataDirectory}/ryuldn/otherTitleIds.txt\`;" \
+                     "this.filePath = \`\''${dataDirectory}/otherTitleIds.txt\`;"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    cp -r dist $out
+    cp -r package.json package-lock.json node_modules public $out
+
+    makeWrapper '${nodejs}/bin/node' "$out/bin/ryujinx-ldn-website" --add-flags "$out/index.js"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://ldn.ryujinx.app";
+    description = "Website which connects to a RyuLDN server";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.SchweGELBin ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ryujinx-ldn-website";
+  };
+})
