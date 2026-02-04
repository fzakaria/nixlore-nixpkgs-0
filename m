From: "Mag1cByt3s" <ppeinecke@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equibop: don't enable speech-dispatcher by default
Date: Wed, 04 Feb 2026 04:46:00 +0000
Message-ID: <486823.patch.c3efb463bb26@nixpkgs.nixlore.dev>
In-Reply-To: <486823@nixpkgs.nixlore.dev>
References: <486823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486823/commits/c3efb463bb26187b073af8c63bc87ad7cfdbec7d
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling Chromium's speech-dispatcher integration currently causes a
startup crash (SIGTRAP) for some users.

Keep support opt-in via NIXOS_SPEECH instead of forcing it on.
---
 pkgs/by-name/eq/equibop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 1bfab3746d79..f967e016c873 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -146,7 +146,6 @@ stdenv.mkDerivation (finalAttrs: {
       ' \
       --add-flags $out/opt/Equibop/resources/app.asar \
       ${lib.strings.optionalString withTTS ''
-        --run 'if [[ "''${NIXOS_SPEECH:-default}" != "False" ]]; then NIXOS_SPEECH=True; else unset NIXOS_SPEECH; fi' \
         --add-flags "\''${NIXOS_SPEECH:+--enable-speech-dispatcher}" \
       ''} \
       ${lib.optionalString withMiddleClickScroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
