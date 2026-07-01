From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gopodder: init at 1.2.1
Date: Wed, 01 Jul 2026 22:54:08 +0000
Message-ID: <537614.patch.94b29b15e747@nixpkgs.nixlore.dev>
In-Reply-To: <537614@nixpkgs.nixlore.dev>
References: <537614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537614/commits/94b29b15e7479bc4df4307db1a8557a5a3a5fc1f
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/go/gopodder/package.nix

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
new file mode 100644
index 000000000000..944c70fe416e
--- /dev/null
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gopodder";
+  version = "1.2.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cbrgm";
+    repo = "gopodder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-o/iQnr8WLArecRyMttCluuEYwKirKsOJyj5a7tdulVo=";
+  };
+
+  vendorHash = "sha256-iG2IUfBVLQ7P0W4HOiGShVyD4mGUQ0dfGjG4XIYVtWU=";
+
+  ldflags = [
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.Revision=${finalAttrs.src.tag}"
+    "-X main.BuildDate=1970-01-01"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  __darwinAllowLocalNetworking = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Self-hostable podcast synchronization server compatible with the gPodder API";
+    homepage = "https://github.com/cbrgm/gopodder";
+    changelog = "https://github.com/cbrgm/gopodder/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nielmin ];
+    mainProgram = "gopodder";
+  };
+})
