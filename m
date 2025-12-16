From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ycwd: init at 0-unstable-2025-07-09
Date: Tue, 16 Dec 2025 19:02:49 +0000
Message-ID: <471436.patch.ff7438d50508@nixpkgs.nixlore.dev>
In-Reply-To: <471436@nixpkgs.nixlore.dev>
References: <471436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471436/commits/ff7438d5050890412c87c4ecb13d874b7c2f03be
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycwd/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/yc/ycwd/package.nix

diff --git a/pkgs/by-name/yc/ycwd/package.nix b/pkgs/by-name/yc/ycwd/package.nix
new file mode 100644
index 000000000000..34fbe73dd2ff
--- /dev/null
+++ b/pkgs/by-name/yc/ycwd/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "ycwd";
+  version = "0-unstable-2025-07-09";
+
+  src = fetchFromGitHub {
+    owner = "blinry";
+    repo = "ycwd";
+    rev = "5676dafe3700ac76e071424a47407186a08d1c77";
+    hash = "sha256-HFRS+cNHKloASKXB/Tlrvpsmbg78V4lrNx9WehyzMxE=";
+  };
+
+  cargoHash = "sha256-HTlIcrn/QtyY2vLxfeC2RXD1mniWYE7m/rV1QBI4PZc=";
+
+  meta = {
+    description = "Helps replace xcwd on Wayland compositors";
+    homepage = "https://github.com/blinry/ycwd";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ lenny ];
+    mainProgram = "ycwd";
+  };
+}
