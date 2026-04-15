From: "Tricia Tan" <t@nbitslabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portkey-gateway: init at 1.15.2
Date: Wed, 15 Apr 2026 10:38:05 +0000
Message-ID: <510256.patch.5a680b883816@nixpkgs.nixlore.dev>
In-Reply-To: <510256@nixpkgs.nixlore.dev>
References: <510256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510256/commits/5a680b8838169dbd4165ec2a8b130c690c9ee5d6
X-GitHub-Login: trishtzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portkey-gateway/package.nix | 62 +++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/po/portkey-gateway/package.nix

diff --git a/pkgs/by-name/po/portkey-gateway/package.nix b/pkgs/by-name/po/portkey-gateway/package.nix
new file mode 100644
index 000000000000..79e5d57b52a7
--- /dev/null
+++ b/pkgs/by-name/po/portkey-gateway/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+  nodejs_20,
+  nix-update-script,
+  patch-package,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "portkey-gateway";
+  version = "1.15.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Portkey-AI";
+    repo = "gateway";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uHIUS9qfFLB1iL/NTtAL/11lizxAGCpiT648/0aHSm8=";
+  };
+
+  npmDepsHash = "sha256-ooViuZzr2lKk1waVd51+pLO597mCr94tZbvhfpLlMYc=";
+
+  # Upstream targets Node 20.x
+  nodejs = nodejs_20;
+
+  nativeBuildInputs = [
+    jq
+    patch-package
+  ];
+
+  # Required for patch-package to modify node_modules
+  makeCacheWritable = true;
+
+  # Rewrite bin field so buildNpmPackage auto-generates the wrapper correctly
+  # (upstream uses string form which doesn't work well with scoped package names)
+  postPatch = ''
+    # With __structuredAttrs, npmDeps is a bash variable but not exported,
+    # so the prefetch-npm-deps Rust binary can't find it via env::var_os.
+    export npmDeps
+    ${lib.getExe jq} '.bin = {"portkey-gateway": "build/start-server.js"}' package.json > package.json.tmp
+    mv package.json.tmp package.json
+  '';
+
+  # Apply upstream's patch-package patches to node_modules
+  postConfigure = ''
+    patch-package
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast AI gateway for routing to 200+ LLMs with one fast and friendly API";
+    homepage = "https://github.com/Portkey-AI/gateway";
+    changelog = "https://github.com/Portkey-AI/gateway/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "portkey-gateway";
+    maintainers = with lib.maintainers; [ trishtzy ];
+  };
+})
