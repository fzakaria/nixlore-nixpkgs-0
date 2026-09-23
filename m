From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.lomiri.greeter: Set wallpaper, sleep abit before session screenshot
Date: Wed, 23 Sep 2026 13:38:00 +0000
Message-ID: <566204.patch.0a1ef970beb9@nixpkgs.nixlore.dev>
In-Reply-To: <566204@nixpkgs.nixlore.dev>
References: <566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566204/commits/0a1ef970beb96781fa406e880b38247e25e49edf
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Wallpaper helps a *little* bit with greeter OCR
- icewm session screenshot might happen before the session has actually started displaying anything...
---
 nixos/tests/lomiri.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 43c869bb102c..d0a132936cfd 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -396,6 +396,10 @@ in
           };
           services.displayManager.defaultSession = lib.mkForce "none+icewm";
 
+          programs.dconf.profiles.user.databases = [
+            (lomiriWallpaperDconfSettings pkgs)
+          ];
+
           environment.variables = {
             LOMIRI_RUNNING_IN_VM = "1";
           };
@@ -417,6 +421,7 @@ in
               # Login
               machine.send_chars("${password}\n")
               machine.wait_for_x()
+              machine.sleep(datetime.timedelta(seconds=10))
               machine.screenshot("session_launched")
         '';
     }
