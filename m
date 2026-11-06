From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tor-browser: add support for speech synthesis
Date: Fri, 06 Nov 2026 11:08:14 +0000
Message-ID: <583975.patch.b15bfb835b1b@nixpkgs.nixlore.dev>
In-Reply-To: <583975@nixpkgs.nixlore.dev>
References: <583975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583975/commits/b15bfb835b1b618e6521a91119080acaf188bffa
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tor-browser/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 9d1291011230..db3f74666195 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -55,6 +55,9 @@
   libvaSupport ? mediaSupport,
   libva,
 
+  speechSynthesisSupport ? stdenv.hostPlatform.isLinux,
+  speechd-minimal,
+
   # Whether to use IPC for communicating with Tor
   useIPCTorService ? false,
   # Whether to disable multiprocess support
@@ -100,6 +103,7 @@ let
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
     ++ lib.optionals mediaSupport [ ffmpeg_8 ]
+    ++ lib.optionals speechSynthesisSupport [ speechd-minimal ]
   );
 
   version = "16.0";
