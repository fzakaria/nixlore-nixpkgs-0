From: "gwg313" <gwg313@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoscope: init at 0.8.1
Date: Sun, 03 May 2026 21:33:55 +0000
Message-ID: <516244.patch.948f65ed45ad@nixpkgs.nixlore.dev>
In-Reply-To: <516244@nixpkgs.nixlore.dev>
References: <516244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516244/commits/948f65ed45adde8d315075aeea908be785475e21
X-GitHub-Login: gwg313
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: gwg313 <gwg313@pm.me>
---
 pkgs/by-name/oc/octoscope/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/oc/octoscope/package.nix

diff --git a/pkgs/by-name/oc/octoscope/package.nix b/pkgs/by-name/oc/octoscope/package.nix
new file mode 100644
index 000000000000..e6fd23ceab29
--- /dev/null
+++ b/pkgs/by-name/oc/octoscope/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "octoscope";
+  version = "0.8.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gfazioli";
+    repo = "octoscope";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2Wz7l1ev9TOdo2p7poa+WinqgqD0lvjOKZs10UYYDEw=";
+  };
+
+  vendorHash = "sha256-d2bn0MS4GMSX5bW/aCkJcKW2DKJo/jQBBh8J8N3Z5Ys=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "A terminal dashboard for your GitHub account, or anyone else's public GitHub profile.";
+    homepage = "https://github.com/gfazioli/octoscope";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gwg313 ];
+    mainProgram = "octoscope";
+  };
+})
