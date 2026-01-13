From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] filled in package, missing hash
Date: Tue, 13 Jan 2026 23:23:32 +0000
Message-ID: <479859.patch.75c702a877b3@nixpkgs.nixlore.dev>
In-Reply-To: <479859@nixpkgs.nixlore.dev>
References: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859/commits/75c702a877b3de71170aaaa6661ca3db8bc10d56
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 30 +++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index e69de29bb2d1..8460a03d062a 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hyprlog";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "gusjengis";
+    repo = "hyprlog";
+    rev = "v${version}";
+    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+  };
+
+  cargoLock = {
+    lockFile = ./Cargo.lock;
+  };
+
+  meta = with lib; {
+    description = "Hyprland focus/activity logger";
+    homepage = "https://github.com/gusjengis/hyprlog";
+    license = licenses.mit;
+    maintainers = [ maintainers.gusjengis ];
+    mainProgram = "hyprlog";
+    platforms = platforms.linux;
+  };
+}
