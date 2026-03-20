From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipsw: init at 3.1.665
Date: Fri, 20 Mar 2026 01:15:09 +0000
Message-ID: <501488.patch.791cb78299d9@nixpkgs.nixlore.dev>
In-Reply-To: <501488@nixpkgs.nixlore.dev>
References: <501488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501488/commits/791cb78299d9dca352af41cf68c1c4a37a3e6b0f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipsw/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ip/ipsw/package.nix

diff --git a/pkgs/by-name/ip/ipsw/package.nix b/pkgs/by-name/ip/ipsw/package.nix
new file mode 100644
index 000000000000..27ac7c6ad37b
--- /dev/null
+++ b/pkgs/by-name/ip/ipsw/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGo126Module,
+}:
+
+buildGo126Module (finalAttrs: {
+  version = "3.1.665";
+  pname = "ipsw";
+
+  src = fetchFromGitHub {
+    owner = "blacktop";
+    repo = "ipsw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Oxf+hpNo/Li/S0kVjekp2RArGrYQP7voNBSTz3/Gr+Q=";
+  };
+
+  vendorHash = "sha256-rzOw51n8G9H5Sxr2rCevrmG6z2SqKZOjluYwJzYiY70=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/blacktop/ipsw/cmd/ipsw/cmd.AppVersion==${finalAttrs.version}"
+    "-X github.com/blacktop/ipsw/cmd/ipsw/cmd.AppBuildCommit==${finalAttrs.src.tag}"
+  ];
+
+  subPackages = [
+    "cmd/ipsw"
+  ];
+
+  meta = {
+    description = "iOS/macOS Research Swiss Army Knife";
+    homepage = "https://blacktop.github.io/ipsw";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.viraptor ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ipsw";
+  };
+})
