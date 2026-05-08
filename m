From: "fxai" <fxai@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] subjack: init at 3.0.0
Date: Fri, 08 May 2026 09:59:41 +0000
Message-ID: <517998.patch.db75133b9649@nixpkgs.nixlore.dev>
In-Reply-To: <517998@nixpkgs.nixlore.dev>
References: <517998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517998/commits/db75133b96496e0a4acf01ad3678565f6ea6d3d9
X-GitHub-Login: fxai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subjack/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/su/subjack/package.nix

diff --git a/pkgs/by-name/su/subjack/package.nix b/pkgs/by-name/su/subjack/package.nix
new file mode 100644
index 000000000000..8349159a72a0
--- /dev/null
+++ b/pkgs/by-name/su/subjack/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "subjack";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "haccer";
+    repo = "subjack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AHzBPtMpXy8ZG+lh7PpcvkJkdUal3ONhEQIhMVFSx+A=";
+  };
+
+  vendorHash = "sha256-Ma4kAcMfYm1ltOaAX39j78lxaAnWq03FYyB6rnKv9y8=";
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "DNS Takeover Scanner written in Go";
+    mainProgram = "subjack";
+    homepage = "https://github.com/haccer/subjack";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ fxai ];
+  };
+})
