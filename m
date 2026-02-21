From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lomiri-music-app: Reduce flakiness related to slow mediascanner
Date: Sat, 21 Feb 2026 13:42:11 +0000
Message-ID: <492775.patch.2090477b45d3@nixpkgs.nixlore.dev>
In-Reply-To: <492775@nixpkgs.nixlore.dev>
References: <492775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492775/commits/2090477b45d39732287276488cd8c06a5f4e8469
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When lomiri-music-app is started before mediascanner has indexed any suitable media, navigation gets stuck on a
"no music found, please connect device" page.

mediascanner doesn't log when it is done processing media files, and inspecting ~/.cache/mediascanner-2.0/mediastore.db
is prolly not great either.

Let's assume for now that when the extractor sub-service gets spun up, we're getting close. Also sleep abit afterwards
just in case.
---
 nixos/tests/lomiri-music-app.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/lomiri-music-app.nix b/nixos/tests/lomiri-music-app.nix
index 49872b9938c5..a87cc0aa2248 100644
--- a/nixos/tests/lomiri-music-app.nix
+++ b/nixos/tests/lomiri-music-app.nix
@@ -133,6 +133,11 @@ in
     # mediascanner2 needs to have run, is only started automatically by Lomiri
     machine.systemctl("start mediascanner-2.0.service", "root")
 
+    # Need to wait abit to make sure our test file gets scanned & added to the database.
+    # No good feedback on when this is done... Prolly some time after extractor sub-service is started.
+    machine.wait_for_console_text("Successfully activated service 'com.lomiri.MediaScanner2.Extractor'")
+    machine.sleep(10)
+
     with subtest("lomiri music launches"):
         machine.succeed("lomiri-music-app >&2 &")
         machine.wait_for_console_text("Queue is empty")
