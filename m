From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-rig: init at 0-unstable-2025-10-12
Date: Fri, 06 Nov 2026 15:23:08 +0000
Message-ID: <584046.patch.f41da9ad666a@nixpkgs.nixlore.dev>
In-Reply-To: <584046@nixpkgs.nixlore.dev>
References: <584046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584046/commits/f41da9ad666afc0fe4bb9b24fc2dea50c447ee7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 166b873445cf08a6c051c6ab25866464e0376646)
---
 pkgs/by-name/ma/matrix-rig/package.nix | 27 ++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-rig/package.nix

diff --git a/pkgs/by-name/ma/matrix-rig/package.nix b/pkgs/by-name/ma/matrix-rig/package.nix
new file mode 100644
index 000000000000..d3b722d3624f
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-rig/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "matrix-rig";
+  version = "0-unstable-2025-10-12";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tulir";
+    repo = "matrix-rig";
+    rev = "db4f5bbbac3bc7132d1dc35c09350b5360b180d4";
+    hash = "sha256-1o17wOv20GefUMeZBafAaX9/nvqMwbMcW8kutwYFe7A=";
+  };
+
+  vendorHash = "sha256-Ovpb2exTFWP7BuQIo+e/CPqgYOE/SYL1K7gUygZVK8A=";
+
+  meta = {
+    description = "Vanity room ID generator for Matrix room v12 (MSC4291)";
+    homepage = "https://github.com/tulir/matrix-rig";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ logn ];
+  };
+})
