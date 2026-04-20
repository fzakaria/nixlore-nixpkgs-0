From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvetui: init at 1.3.2
Date: Mon, 20 Apr 2026 19:21:57 +0000
Message-ID: <511843.patch.398677c92512@nixpkgs.nixlore.dev>
In-Reply-To: <511843@nixpkgs.nixlore.dev>
References: <511843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511843/commits/398677c9251252c61214e7ebb66b8dbd1072d2d5
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pvetui/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pv/pvetui/package.nix

diff --git a/pkgs/by-name/pv/pvetui/package.nix b/pkgs/by-name/pv/pvetui/package.nix
new file mode 100644
index 000000000000..44f67fd7290a
--- /dev/null
+++ b/pkgs/by-name/pv/pvetui/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pvetui";
+  version = "1.3.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "devnullvoid";
+    repo = "pvetui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PgxhfDFP0DBrihtkIWFYEOTbXUvp/WuB47iNPHJGr1Q=";
+  };
+
+  vendorHash = "sha256-gGhEW9owJYjI+59X/yJ+tta9AQh9hoBdOBaO5Rojdy8=";
+
+  subPackages = [ "cmd/pvetui" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/devnullvoid/pvetui/internal/version.version=${finalAttrs.version}"
+    "-X github.com/devnullvoid/pvetui/internal/version.commit=${finalAttrs.src.tag}"
+    "-X github.com/devnullvoid/pvetui/internal/version.buildDate=1970-01-01T00:00:00Z"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal UI for Proxmox Virtual Environment";
+    homepage = "https://pvetui.org/";
+    changelog = "https://github.com/devnullvoid/pvetui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ miniharinn ];
+    mainProgram = "pvetui";
+  };
+})
