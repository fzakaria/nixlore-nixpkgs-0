From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bilibili-tui: init at 1.0.6
Date: Sat, 10 Jan 2026 16:40:42 +0000
Message-ID: <478768.patch.ed55103c92db@nixpkgs.nixlore.dev>
In-Reply-To: <478768@nixpkgs.nixlore.dev>
References: <478768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478768/commits/ed55103c92db38c7a963eba6b877118577977644
X-GitHub-Login: nixpkgs-ci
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
