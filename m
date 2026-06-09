From: "Jean-Philippe Braun" <eon@patapon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthbuild: init at 0.8.17
Date: Tue, 09 Jun 2026 07:58:33 +0000
Message-ID: <529806.patch.1af6bf4a4f90@nixpkgs.nixlore.dev>
In-Reply-To: <529806@nixpkgs.nixlore.dev>
References: <529806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529806/commits/1af6bf4a4f909f8920a6f0676e2ceec17fe72263
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the community fork of Earthly.

Earthly is no longer actively maintained.
---
 pkgs/by-name/ea/earthbuild/package.nix | 71 ++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ea/earthbuild/package.nix

diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
new file mode 100644
index 000000000000..10922c058571
--- /dev/null
+++ b/pkgs/by-name/ea/earthbuild/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  testers,
+  earthbuild,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "earthbuild";
+  version = "0.8.17";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Earthbuild";
+    repo = "earthbuild";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ATdNA9KjAXsxMiez3AF6TxK7OujNDABY8jB6hXeSNpc=";
+  };
+
+  vendorHash = "sha256-49FWzLHEbgwWOXT1uPshdY5risFHInA541Mfhu7v08A=";
+  subPackages = [
+    "cmd/earthly"
+    "cmd/debugger"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=v${finalAttrs.src.tag}"
+    "-X main.DefaultBuildkitdImage=docker.io/earthbuild/buildkitd:v${finalAttrs.src.tag}"
+    "-X main.GitSha=v${finalAttrs.src.tag}"
+    "-X main.DefaultInstallationName=earthbuild"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-extldflags '-static'"
+  ];
+
+  tags = [
+    "dfrunmount"
+    "dfrunnetwork"
+    "dfrunsecurity"
+    "dfsecrets"
+    "dfssh"
+  ];
+
+  postInstall = ''
+    mv $out/bin/debugger $out/bin/earthly-debugger
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = earthbuild;
+      version = "v${finalAttrs.src.tag}";
+    };
+  };
+
+  meta = {
+    description = "Simple, fast, and consistent build system for containerized, reproducible builds. Community-maintained fork of Earthly";
+    homepage = "https://www.earthbuild.dev/";
+    changelog = "https://github.com/Earthbuild/earthbuild/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      eonpatapon
+    ];
+  };
+})
