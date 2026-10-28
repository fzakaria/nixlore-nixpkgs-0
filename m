From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] biliup-unwrapped: init at 1.3.4
Date: Wed, 28 Oct 2026 14:20:02 +0000
Message-ID: <580073.patch.51a918f0144d@nixpkgs.nixlore.dev>
In-Reply-To: <580073@nixpkgs.nixlore.dev>
References: <580073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580073/commits/51a918f0144d651e04dac092b4c82d60773db1df
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biliup-unwrapped/package.nix | 73 ++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/bi/biliup-unwrapped/package.nix

diff --git a/pkgs/by-name/bi/biliup-unwrapped/package.nix b/pkgs/by-name/bi/biliup-unwrapped/package.nix
new file mode 100644
index 000000000000..230a80cd25e4
--- /dev/null
+++ b/pkgs/by-name/bi/biliup-unwrapped/package.nix
@@ -0,0 +1,73 @@
+{
+  aws-lc,
+  buildNpmPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "biliup-unwrapped";
+  version = "1.3.4";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "biliup";
+    repo = "biliup";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s5PSTYPXQwfsK8TS9BTGEY8qikmt/R8J7uT0Roiuygo=";
+  };
+
+  cargoHash = "sha256-Kvbuyi51to082YE0dku+hmmPeyWoYUpdh3q0wnMRnd4=";
+  buildAndTestSubdir = "crates/biliup-cli";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    sqlite
+  ];
+
+  postPatch = ''
+    ln -s ${finalAttrs.passthru.frontendDist} out
+  '';
+
+  # Requires network access.
+  doCheck = false;
+
+  passthru = {
+    frontendDist = buildNpmPackage {
+      pname = "biliup-frontend";
+      inherit (finalAttrs) version src;
+
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      # Testing needs to launch a dev server.
+      __darwinAllowLocalNetworking = true;
+
+      npmDepsHash = "sha256-6Y5ZlEhFb9abjhdgWEsg9OMerGI/N8D4heoS221aPJw=";
+
+      installPhase = "cp -r out $out";
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "CLI tool for uploading videos to Bilibili";
+    homepage = "https://biliup.github.io/biliup";
+    changelog = "https://github.com/biliup/biliup/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "biliup";
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.starryreverie ];
+  };
+})
