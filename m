From: "John Hamelink" <me@johnhame.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adbtop: init at 0.2.0
Date: Sun, 15 Nov 2026 08:36:25 +0000
Message-ID: <588515.patch.e7f5737efc8f@nixpkgs.nixlore.dev>
In-Reply-To: <588515@nixpkgs.nixlore.dev>
References: <588515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588515/commits/e7f5737efc8f6af397695b76f58b44eedda76dd3
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adbtop is a useful TUI tool for inspecting CPU, memory, frames,
network and power for one app or the whole phone, over adb and without
requiring root.
---
 pkgs/by-name/ad/adbtop/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ad/adbtop/package.nix

diff --git a/pkgs/by-name/ad/adbtop/package.nix b/pkgs/by-name/ad/adbtop/package.nix
new file mode 100644
index 000000000000..31a1280821aa
--- /dev/null
+++ b/pkgs/by-name/ad/adbtop/package.nix
@@ -0,0 +1,31 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "adbtop";
+  version = "0.2.0";
+  src = fetchFromGitHub {
+    owner = "aabolfazl";
+    repo = "adbtop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rLFom59xf12EMmMpZGRAM2GH1jjiyKGL2FD3++OZUPw=";
+  };
+
+  cargoHash = "sha256-381NifKrTun4GOmrcBJbDk6bPTxN1eYmFbltgzo8Y7o=";
+
+  passthru.updateScript = nix-update-script { };
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Live performance for Android apps, in your terminal and your CI";
+    homepage = "https://github.com/aabolfazl/adbtop";
+    changelog = "https://github.com/aabolfazl/adbtop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.johnhamelink ];
+    mainProgram = "adbtop";
+  };
+})
