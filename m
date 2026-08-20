From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] garm-provider-incus: init at 0.1.5
Date: Thu, 20 Aug 2026 14:05:53 +0000
Message-ID: <554709.patch.6d9ea138d1a7@nixpkgs.nixlore.dev>
In-Reply-To: <554709@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709/commits/6d9ea138d1a709b195ef03294462ec0a526d9325
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../ga/garm-provider-incus/package.nix        | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ga/garm-provider-incus/package.nix

diff --git a/pkgs/by-name/ga/garm-provider-incus/package.nix b/pkgs/by-name/ga/garm-provider-incus/package.nix
new file mode 100644
index 000000000000..990b1002c9ce
--- /dev/null
+++ b/pkgs/by-name/ga/garm-provider-incus/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "garm-provider-incus";
+  version = "0.1.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cloudbase";
+    repo = "garm-provider-incus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0xBNhuULfUYzy6mou80gr/kW6mooIe8h1OCkVO3RdmI=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-X github.com/cloudbase/garm-provider-incus/provider.Version=v${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Incus external provider for GARM";
+    homepage = "https://github.com/cloudbase/garm-provider-incus";
+    changelog = "https://github.com/cloudbase/garm-provider-incus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "garm-provider-incus";
+  };
+})
