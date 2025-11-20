From: "bdim" <i@bdim.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wg-ddns: init at 1.3
Date: Thu, 20 Nov 2025 04:52:50 +0000
Message-ID: <463375.patch.309590a0f491@nixpkgs.nixlore.dev>
In-Reply-To: <463375@nixpkgs.nixlore.dev>
References: <463375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463375/commits/309590a0f491feada24692d588d9646c857edd16
X-GitHub-Login: bdim404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wg-ddns/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/wg/wg-ddns/package.nix

diff --git a/pkgs/by-name/wg/wg-ddns/package.nix b/pkgs/by-name/wg/wg-ddns/package.nix
new file mode 100644
index 000000000000..c50d905f06a9
--- /dev/null
+++ b/pkgs/by-name/wg/wg-ddns/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "wg-ddns";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "fernvenue";
+    repo = "wg-ddns";
+    tag = "v${version}";
+    hash = "sha256-BV57jidn6bPWU/IhhQvIeMF4xHtTm2WZKm4MQRSMM5Y=";
+  };
+
+  vendorHash = "sha256-VfSLrWuvJF4XwAW2BQGxh+3v9RiWmPdysw/nIdt2A9M=";
+
+  meta = {
+    description = "Lightweight tool that provides DDNS dynamic DNS support for WireGuard";
+    homepage = "https://github.com/fernvenue/wg-ddns";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.bdim404 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "wg-ddns";
+  };
+}
