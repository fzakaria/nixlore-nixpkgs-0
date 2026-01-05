From: "Keir Lawson" <keirlawson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] actions-languageserver: init at 0.3.61
Date: Mon, 05 Jan 2026 22:45:46 +0000
Message-ID: <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
In-Reply-To: <477307@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307/commits/0f480b202262f8efb74a4e53f05a0cad73f64239
X-GitHub-Login: keirlawson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ac/actions-languageserver/package.nix     | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ac/actions-languageserver/package.nix

diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
new file mode 100644
index 000000000000..ed9dbaa1fd75
--- /dev/null
+++ b/pkgs/by-name/ac/actions-languageserver/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  npm-lockfile-fix,
+  jq,
+  moreutils,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "actions-languageserver";
+  version = "0.3.61";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "actions";
+    repo = "languageservices";
+    tag = "release-v${finalAttrs.version}";
+    hash = "sha256-hNb4QcgBYfoiaa/X4BZeahiHsF11UwdNa4d+nh8sb3M=";
+    postFetch = ''
+      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
+      ${lib.getExe jq} 'del(.packages[].devDependencies.["rest-api-description"])' $out/package-lock.json | ${moreutils}/bin/sponge $out/package-lock.json
+      ${lib.getExe jq} 'del(.devDependencies.["rest-api-description"])' $out/languageservice/package.json | ${moreutils}/bin/sponge $out/languageservice/package.json
+    '';
+  };
+
+  npmWorkspace = "languageserver";
+
+  npmDepsHash = "sha256-OozKfgupmOYX4LnKnPFw14sWD/yjRPk7a63hoJ4LD/Y=";
+
+  preBuild = ''
+    patchShebangs .
+    npm run build --workspace=expressions
+    npm run build --workspace=workflow-parser
+    npm run build --workspace=languageservice
+  '';
+
+  # Copy workspace packages to output to fix symlinks
+  postInstall = ''
+    cp -r expressions workflow-parser languageservice languageserver $out/lib/node_modules/actions-languageservices/
+  '';
+
+  meta = {
+    homepage = "https://github.com/actions/languageservices";
+    description = "Language server for GitHub Actions";
+    changelog = "https://github.com/actions/languageservices/releases/tag/release-v${finalAttrs.version}";
+
+    mainProgram = "actions-languageserver";
+    maintainers = with lib.maintainers; [ keirlawson ];
+    license = with lib.licenses; [ mit ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+      "aarch64-linux"
+    ];
+  };
+})
