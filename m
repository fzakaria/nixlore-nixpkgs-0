From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] heroic-unwrapped: drop --disable-gpu-compositing
Date: Sun, 08 Nov 2026 02:46:19 +0000
Message-ID: <584805.patch.dd7fc2720bf3@nixpkgs.nixlore.dev>
In-Reply-To: <584805@nixpkgs.nixlore.dev>
References: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805/commits/dd7fc2720bf3c224b5e80aa651825284810442cb
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround for electron#32317 (Windows, Electron 15/16) is no
longer needed. Tested on an RX 7900 XTX under Wayland and X11: GPU
compositing renders correctly, while the flag forced software
compositing and WebGL/WebGPU readback. Users who need it can still pass
it via heroic's commandLineArgs.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 0b2ca4044938..6f16301b2773 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -151,9 +151,6 @@ stdenv.mkDerivation (finalAttrs: {
     "--set"
     "ELECTRON_FORCE_IS_PACKAGED"
     "1"
-    # Works around https://github.com/electron/electron/issues/32317
-    "--add-flags"
-    "--disable-gpu-compositing"
     "--add-flags"
     "${placeholder "out"}/share/heroic/resources/app.asar"
     "--add-flags"
