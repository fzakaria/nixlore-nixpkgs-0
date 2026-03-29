From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 18:56:31 +0000
Message-ID: <504779.patch.1780a5156c4f@nixpkgs.nixlore.dev>
In-Reply-To: <504779@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779/commits/1780a5156c4f58ba91f4ae61a4dc3a850e4a970e
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headlamp-frontend/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/he/headlamp-frontend/package.nix

diff --git a/pkgs/by-name/he/headlamp-frontend/package.nix b/pkgs/by-name/he/headlamp-frontend/package.nix
new file mode 100644
index 000000000000..191a68b1547c
--- /dev/null
+++ b/pkgs/by-name/he/headlamp-frontend/package.nix
@@ -0,0 +1,53 @@
+{
+  buildNpmPackage,
+  headlamp-server,
+}:
+
+buildNpmPackage {
+  pname = "headlamp-frontend";
+  inherit (headlamp-server) version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${headlamp-server.src.name}/frontend";
+
+  npmDepsHash = "sha256-cjar6j5Wzh5monp9YxrsrnGDxgjlT+YRFh5mgZcImKI=";
+
+  postPatch = ''
+    chmod -R u+w ../app
+    cp ${headlamp-server.src}/app/package.json ../app/package.json
+    substituteInPlace package.json --replace-fail '"prebuild": "npm run make-version",' ""
+  '';
+
+  preBuild = ''
+    cat > .env <<EOF
+    REACT_APP_HEADLAMP_VERSION=${headlamp-server.version}
+    REACT_APP_HEADLAMP_GIT_VERSION=v${headlamp-server.version}
+    REACT_APP_HEADLAMP_PRODUCT_NAME=Headlamp
+    REACT_APP_ENABLE_REACT_QUERY_DEVTOOLS=false
+    REACT_APP_HEADLAMP_SIDEBAR_DEFAULT_OPEN=true
+    EOF
+  '';
+
+  env = {
+    PUBLIC_URL = "./";
+    NODE_OPTIONS = "--max-old-space-size=8096";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    cp -r build $out
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit (headlamp-server.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
+}
