From: "Martin Becze" <martin@becze.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anytype-cli: init at 0.3.1
Date: Mon, 04 May 2026 10:28:51 +0000
Message-ID: <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
In-Reply-To: <516438@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438/commits/dbfd4dad535d8fbd95d287e7b3b57571dd6fa578
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/an/anytype-cli/package.nix | 47 +++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/an/anytype-cli/package.nix

diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
new file mode 100644
index 000000000000..527f651eca3a
--- /dev/null
+++ b/pkgs/by-name/an/anytype-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  tantivy-go,
+}:
+buildGoModule (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "anytype-cli";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "anyproto";
+    repo = "anytype-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9jJ4FV4ASUrhUvW/lI4qs7AmK06OkPfnD0+okl5blrs=";
+  };
+
+  vendorHash = "sha256-7J/nW4Jn2vdAs8sN+rV3wg6nV3JhtQrnLwlxNI0uja0=";
+  proxyVendor = true;
+
+  env.CGO_ENABLED = 1;
+  env.CGO_LDFLAGS = "-L${tantivy-go}/lib";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/anyproto/anytype-cli/core.Version=v${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Command-line interface for interacting with Anytype";
+    homepage = "https://github.com/anyproto/anytype-cli";
+    changelog = "https://github.com/anyproto/anytype-cli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    mainProgram = "anytype-cli";
+    maintainers = with lib.maintainers; [
+      adda
+      wanderer
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
