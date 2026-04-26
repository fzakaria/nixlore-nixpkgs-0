From: "Alba Mendez" <me@alba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ebuse: init at 0-unstable-2024-12-02
Date: Sun, 26 Apr 2026 00:41:08 +0000
Message-ID: <513534.patch.b3dace30e6f4@nixpkgs.nixlore.dev>
In-Reply-To: <513534@nixpkgs.nixlore.dev>
References: <513534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513534/commits/b3dace30e6f4176016bccb2166bb57a30b89ebb0
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/ebuse/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/eb/ebuse/package.nix

diff --git a/pkgs/by-name/eb/ebuse/package.nix b/pkgs/by-name/eb/ebuse/package.nix
new file mode 100644
index 000000000000..41242be66cf5
--- /dev/null
+++ b/pkgs/by-name/eb/ebuse/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "ebuse";
+  version = "0-unstable-2024-12-02";
+
+  src = fetchFromGitHub {
+    owner = "ebroder";
+    repo = "ebuse";
+    rev = "7069d850c8f3925956965ee1a8e3e7b80582c76e";
+    hash = "sha256-utBnNuSuwxY5myE9kW1j2O7PFypmZPWPnzd9MeKVT4g=";
+  };
+
+  vendorHash = "sha256-svAuNUCLCnD7HiQkszrdG2QA9yTujTD49FArO8h+O9g=";
+
+  # needed because of #506926
+  proxyVendor = true;
+
+  tags = [
+    # the application doesn't use gonbdserver's ceph support; disabling it makes the build much more portable / small
+    # https://github.com/abligh/gonbdserver/blob/9abaa2fed84fea02e090dbdd16be7bd20162e8b6/nbd/rbd.go#L3-L7
+    "noceph"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Access an EBS snapshot directly through NBD";
+    homepage = "https://github.com/ebroder/ebuse";
+    license = lib.licenses.mit;
+    mainProgram = "ebuse";
+    maintainers = with lib.maintainers; [ mildsunrise ];
+  };
+}
