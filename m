From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghw: init at 0.21.2
Date: Wed, 17 Dec 2025 18:34:56 +0000
Message-ID: <471745.patch.6008bb8c004d@nixpkgs.nixlore.dev>
In-Reply-To: <471745@nixpkgs.nixlore.dev>
References: <471745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471745/commits/6008bb8c004dfcf898a835d0a249ebd4eb0d5b30
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghw/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghw/package.nix

diff --git a/pkgs/by-name/gh/ghw/package.nix b/pkgs/by-name/gh/ghw/package.nix
new file mode 100644
index 000000000000..4a48651f44e4
--- /dev/null
+++ b/pkgs/by-name/gh/ghw/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "ghw";
+  version = "0.21.2";
+
+  src = fetchFromGitHub {
+    owner = "jaypipes";
+    repo = "ghw";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WZGEhrgHmJ/4puvDPYLq3iU+Ddf1PnptRj0ehcDbjZQ=";
+  };
+  vendorHash = "sha256-lItNgi65HQASNQufUdhvEoNtrltkW+0hBHUlFZjfneE=";
+
+  subPackages = [ "cmd/..." ];
+  doCheck = false; # wants to read from /sys and other places not allowed
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Go HardWare discovery/inspection library";
+    mainProgram = "ghwc";
+    homepage = "https://github.com/jaypipes/ghw";
+    maintainers = [ lib.maintainers.mmlb ];
+    license = lib.licenses.asl20;
+  };
+})
