From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] nixosTests.zoom-us.x11: test without PulseAudio or portals
Date: Thu, 10 Dec 2026 17:36:55 +0000
Message-ID: <600436.patch.92ac6aa130d4@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/92ac6aa130d4c77aae491698a7bcc7a8658e2c2d
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zoom-us/x11.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/zoom-us/x11.nix b/nixos/tests/zoom-us/x11.nix
index a4358114383d..b334db14ab1c 100644
--- a/nixos/tests/zoom-us/x11.nix
+++ b/nixos/tests/zoom-us/x11.nix
@@ -5,12 +5,17 @@
 
   nodes.machine = {
     imports = [ ../common/x11.nix ];
+
+    # Zoom must also start without libpulse.
+    services.pipewire.enable = false;
   };
 
   testScript = ''
     def find_zoom_window():
         return next((n for n in machine.get_window_names() if ZOOM_WINDOW in n), None)
 
+    check_fhsenv(absent=["usr/lib64/libpulse.so.0", "usr/share/xdg-desktop-portal"])
+
     machine.succeed("which zoom")  # fail early if this is missing
     machine.wait_for_x()
     machine.execute(ZOOM_COMMAND)
