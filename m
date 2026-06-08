From: "Philip Johansson" <philip@phlipphlop.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bindery: init at 1.17.0
Date: Mon, 08 Jun 2026 21:15:28 +0000
Message-ID: <529669.patch.e08ddef2cb8a@nixpkgs.nixlore.dev>
In-Reply-To: <529669@nixpkgs.nixlore.dev>
References: <529669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529669/commits/e08ddef2cb8a05671eee421f92d3d0271b7475a7
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bindery/package.nix | 69 +++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/bi/bindery/package.nix

diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
new file mode 100644
index 000000000000..2dfd8dd0bacb
--- /dev/null
+++ b/pkgs/by-name/bi/bindery/package.nix
@@ -0,0 +1,69 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  lib,
+  nodejs,
+  npmHooks,
+}:
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "bindery";
+  version = "1.17.0";
+
+  src = fetchFromGitHub {
+    owner = "vavallee";
+    repo = "bindery";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Xwm1U5sz4qY0M57TPkI3pmVxmPdefBENB4ucgO6djtE=";
+  };
+  vendorHash = "sha256-G97Q6yOlGF+LSadmkm3afrHedUSZUro6VxOd8RUD7vw=";
+  subPackages = "cmd/bindery";
+
+  npmDeps = fetchNpmDeps {
+    src = "${finalAttrs.src}/web";
+    hash = "sha256-EHgKGEbiZ6Yousddczmsn9cAhBM8tLq2VgmqAL5y15M=";
+  };
+
+  npmRoot = "web";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+  ];
+
+  preBuild = ''
+    npm --prefix="$npmRoot" run build
+    cp -r "$npmRoot"/dist/* internal/webui/dist/
+    CC="$CC_FOR_BUILD" LD="$CC_FOR_BUILD" GOOS= GOARCH= go generate ./...
+  '';
+
+  env.CGO_ENABLED = 0;
+
+  checkFlags =
+    let
+      skippedTests = [
+        "TestIndexerCRUD"
+        "TestIndexerCreate_DuplicateURL"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  meta = {
+    description = "Automated book download manager for Usenet";
+    homepage = "https://github.com/vavallee/bindery";
+    changelog = "https://github.com/vavallee/bindery/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flyingpeakock ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "bindery";
+  };
+})
