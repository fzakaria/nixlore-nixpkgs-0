From: "user12xxxxxx" <nauteshkanojiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tetro-tui: init at 3.5.2
Date: Sun, 31 May 2026 08:49:28 +0000
Message-ID: <526254.patch.ba2ae3b64864@nixpkgs.nixlore.dev>
In-Reply-To: <526254@nixpkgs.nixlore.dev>
References: <526254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526254/commits/ba2ae3b6486408829a0b96fd3866373ab25e1c66
X-GitHub-Login: user12xxxxxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetro-tui/package.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/te/tetro-tui/package.nix

diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
new file mode 100644
index 000000000000..8ba2e9ed4c1c
--- /dev/null
+++ b/pkgs/by-name/te/tetro-tui/package.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tetro-tui";
+  version = "3.5.2";
+
+  src = fetchFromGitHub {
+    owner = "Strophox";
+    repo = "tetro-tui";
+    rev = "v${version}";
+    hash = "sha256-9UHP3mo7sEjVPtBdLgbJpW3RlyXA8zAbY20CgBVdptg=";
+  };
+
+  cargoHash = "sha256-fBbHwCnlUuas+g1dFIRmOZM+hD32tp/++k1KNEFzphY=";
+
+  meta = with lib; {
+    description = "Tetro TUI is a terminal-based but modern tetromino-stacking game that is customizable and cross-platform.";
+    homepage = "https://github.com/Strophox/tetro-tui";
+    license = licenses.mit;
+    mainProgram = "tetro-tui";
+    platforms = platforms.linux;
+  };
+}
