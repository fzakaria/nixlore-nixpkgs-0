From: "Ivan Gankevich" <ivan@igankevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio: Fix RTP receiver port
Date: Sat, 21 Mar 2026 16:49:13 +0000
Message-ID: <501985.patch.be0d141ea976@nixpkgs.nixlore.dev>
In-Reply-To: <501985@nixpkgs.nixlore.dev>
References: <501985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501985/commits/be0d141ea97662de115d179c3a948339c4feb52b
X-GitHub-Login: igankevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit applies a patch for PulseAudio that fixes wrong RTP port.
Without this patch `module-rtp-send` can't communicate with
`module-rtp-recv` because the latter binds on port 37670 and the former
expects it on the port 9875. The port is hard-coded and can't be changed
via configuration.
---
 pkgs/by-name/pu/pulseaudio/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 16446fd21597..455501e180c2 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -94,6 +94,12 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/commit/ed3d4f0837f670e5e5afb1afa5bcfc8ff05d3407.patch";
       hash = "sha256-fMJ3EYq56sHx+zTrG6osvI/QgnhqLvWiifZxrRLMvns=";
     })
+    # Fix RTP receiver binding on the wrong port (37670 instead of 9875).
+    (fetchpatch2 {
+      name = "rtp-recv-remove-inappropriate-byte-order-conversion.patch";
+      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/commit/8ef0d597a1561ee9988dc31f04925e4412d69957.patch";
+      hash = "sha256-C5TaK5paV6UGBoa4QA5rj0f5PNBD/F9UwoTkd0ezTLY=";
+    })
   ];
 
   postPatch = ''
