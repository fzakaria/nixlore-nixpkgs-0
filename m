From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ctrld: init at 1.5.0
Date: Mon, 07 Sep 2026 01:09:15 +0000
Message-ID: <560735.patch.f97daa66854f@nixpkgs.nixlore.dev>
In-Reply-To: <560735@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735/commits/f97daa66854ff8a6a288242e76a80cfaf5654124
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctrld/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ct/ctrld/package.nix

diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
new file mode 100644
index 000000000000..dc14aea2e204
--- /dev/null
+++ b/pkgs/by-name/ct/ctrld/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ctrld";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Control-D-Inc";
+    repo = "ctrld";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KrkEI07wfddDGmor2VT3I5gGmeZX75UGLZl++a6sE+c=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-rsRlInNk6/C9DzJLbCoQSbV1exGfstbTxE8qitKmZ0c=";
+  subPackages = [ "cmd/ctrld" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/Control-D-Inc/ctrld/cmd/cli.version=v${finalAttrs.version}"
+  ];
+
+  meta = {
+    license = lib.licenses.mit;
+    description = "A highly configurable, multi-protocol DNS forwarding proxy";
+    homepage = "https://github.com/Control-D-Inc/ctrld";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ aliheidary1381 ];
+    mainProgram = "ctrld";
+  };
+})
