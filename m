From: "moritzrfs" <m.reufsteck@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bentopdf: init at 1.15.4
Date: Wed, 07 Jan 2026 20:41:55 +0000
Message-ID: <477863.patch.be0dc0ee0436@nixpkgs.nixlore.dev>
In-Reply-To: <477863@nixpkgs.nixlore.dev>
References: <477863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477863/commits/be0dc0ee04368f8573001cfc19bc59d3e72ae31a
X-GitHub-Login: moritzrfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bentopdf/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/be/bentopdf/package.nix

diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
new file mode 100644
index 000000000000..23aa3fe38e29
--- /dev/null
+++ b/pkgs/by-name/be/bentopdf/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  jq,
+}:
+
+buildNpmPackage rec {
+  pname = "bentopdf";
+  version = "1.15.4";
+
+  src = fetchFromGitHub {
+    owner = "alam00000";
+    repo = "bentopdf";
+    rev = "v${version}";
+    hash = "sha256-6CuAO8dgk7S9cgiFcwELXgIS1Cyol8Vk26LTtRn6oE0=";
+  };
+
+  npmDepsHash = "sha256-hvkES1/rfBDEIMyeGFDkGe/YwXZgYvy/RzHyc9dCrSI=";
+
+  nativeBuildInputs = [ jq ];
+
+  postPatch = ''
+    # Remove dependencies from package.json that are provided as local files
+    jq 'del(.dependencies."embedpdf-snippet") | del(.dependencies."xlsx")' package.json > package.json.tmp && mv package.json.tmp package.json
+
+    # Remove dependencies from package-lock.json
+    jq '
+      del(.packages."node_modules/embedpdf-snippet") |
+      del(.packages."node_modules/xlsx") |
+      del(.packages."".dependencies."embedpdf-snippet") |
+      del(.packages."".dependencies."xlsx")
+    ' package-lock.json > package-lock.json.tmp && mv package-lock.json.tmp package-lock.json
+  '';
+
+  makeCacheWritable = true;
+
+  # Re-add local dependencies before build
+  preBuild = ''
+    npm install --no-save vendor/embedpdf/embedpdf-snippet-1.5.0.tgz vendor/sheetjs/xlsx-0.20.2.tgz
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/bentopdf
+    cp -r dist/* $out/share/bentopdf/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A Privacy First PDF Toolkit";
+    homepage = "https://github.com/alam00000/bentopdf";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ moritzrfs ];
+    platforms = lib.platforms.all;
+  };
+}
