From: "Ivar Larsson" <ivar@larsson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yopass: init at 14.2.0
Date: Sat, 13 Sep 2025 20:29:24 +0000
Message-ID: <442730.patch.5ba89d5ce2e0@nixpkgs.nixlore.dev>
In-Reply-To: <442730@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730/commits/5ba89d5ce2e0f7863a289940c19a0d4ac67c9e1d
X-GitHub-Login: ivarmedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yopass/package.nix | 51 ++++++++++++++++++++++++++++++
 pkgs/by-name/yo/yopass/website.nix | 35 ++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/yo/yopass/package.nix
 create mode 100644 pkgs/by-name/yo/yopass/website.nix

diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
new file mode 100644
index 000000000000..087c4b028719
--- /dev/null
+++ b/pkgs/by-name/yo/yopass/package.nix
@@ -0,0 +1,51 @@
+{
+  buildGoModule,
+  callPackage,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  lib,
+}:
+let
+  version = "14.2.0";
+  src = fetchFromGitHub {
+    owner = "jhaals";
+    repo = "yopass";
+    tag = version;
+    hash = "sha256-cctouzn2HGV08Ytns2ZzvbnIj88/GRnUio2vHzeS3nA=";
+  };
+
+  website = callPackage ./website.nix { inherit src version; };
+in
+buildGoModule (finalAttrs: {
+  inherit version src;
+  pname = "yopass";
+
+  vendorHash = "sha256-U+P6Ioj1hXWtlUtCbG8gD9ORugkJMbqWeXSC1pPmMig=";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  subPackages = [
+    "cmd/yopass"
+    "cmd/yopass-server"
+  ];
+
+  checkFlags = [
+    # Disable tests that require network access
+    "-skip=TestSecretNotFoundError"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/yopass-server \
+      --add-flags "--asset-path ${website}"
+  '';
+
+  meta = {
+    description = "Secure sharing of secrets, passwords and files";
+    homepage = "https://github.com/jhaals/yopass";
+    changelog = "https://github.com/jhaals/yopass/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ivarmedi ];
+    mainProgram = "yopass";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/yo/yopass/website.nix b/pkgs/by-name/yo/yopass/website.nix
new file mode 100644
index 000000000000..e03f62cafcf2
--- /dev/null
+++ b/pkgs/by-name/yo/yopass/website.nix
@@ -0,0 +1,35 @@
+{
+  fetchYarnDeps,
+  nodejs-slim,
+  src,
+  stdenv,
+  version,
+  yarnBuildHook,
+  yarnConfigHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "yopass-website";
+  inherit version;
+
+  src = src + "/website";
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/yarn.lock";
+    hash = "sha256-uNtQCAu2LtE8O7AjGaXnlKsHxc5nX2AxEb+3awyNBOA=";
+  };
+
+  nativeBuildInputs = [
+    yarnConfigHook
+    yarnBuildHook
+    nodejs-slim
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mv dist $out
+
+    runHook postInstall
+  '';
+})
