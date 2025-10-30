From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] nixosTests.mpd: put mpd.conf files in $out
Date: Thu, 30 Oct 2025 13:12:50 +0000
Message-ID: <456989.patch.2df4d2030f03@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/2df4d2030f0312725c168d2c4768d6dec443fe3c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 9fe1579169d4..a6fce888375f 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -134,5 +134,8 @@ in
     # The PulseAudio-based server is configured not to accept external client connections
     # to perform the following test:
     client.fail(f"{mpc} -h serverPulseAudio status")
+    # For inspecting these files
+    serverALSA.copy_from_vm("/run/mpd/mpd.conf", "ALSA")
+    serverPulseAudio.copy_from_vm("/run/mpd/mpd.conf", "PulseAudio")
   '';
 }
