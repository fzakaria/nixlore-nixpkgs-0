From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bilibili-tui: init at 1.0.6
Date: Sun, 11 Jan 2026 15:02:48 +0000
Message-ID: <479051.patch.84a8f37d7f60@nixpkgs.nixlore.dev>
In-Reply-To: <479051@nixpkgs.nixlore.dev>
References: <479051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479051/commits/84a8f37d7f60df414d0c32ca2475ab639ecfc9c1
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3cbdd11578652163564e392c6ac1e510aa94b4f7)
---
 pkgs/by-name/bi/bilibili-tui/package.nix | 53 ++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/bi/bilibili-tui/package.nix

diff --git a/pkgs/by-name/bi/bilibili-tui/package.nix b/pkgs/by-name/bi/bilibili-tui/package.nix
new file mode 100644
index 000000000000..8cefe05b3c67
--- /dev/null
+++ b/pkgs/by-name/bi/bilibili-tui/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  pkg-config,
+  makeWrapper,
+  openssl,
+  mpv-unwrapped,
+  yt-dlp-light,
+
+  withMpv ? true,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bilibili-tui";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "MareDevi";
+    repo = "bilibili-tui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nWUFcKQgUNaiVU0zgSB8LTdvUruc8fovCAembQz5w3I=";
+  };
+
+  cargoHash = "sha256-KvJpMQuvZM/s3b4/Pzmeucb95KeuuUx4bz3sJsKyLc8=";
+
+  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkg-config ];
+
+  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
+  # Wrap mpv as fallback; users should prefer their system's mpv in PATH
+  postInstall = lib.optionalString withMpv ''
+    wrapProgram $out/bin/bilibili-tui \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          mpv-unwrapped
+          yt-dlp-light
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Terminal user interface (TUI) client for Bilibili";
+    homepage = "https://maredevi.moe/projects/bilibili-tui/";
+    downloadPage = "https://github.com/MareDevi/bilibili-tui/releases";
+    changelog = "https://github.com/MareDevi/bilibili-tui/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ puiyq ];
+    mainProgram = "bilibili-tui";
+  };
+})
