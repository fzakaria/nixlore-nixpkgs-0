From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phosh: set i18n.inputMethod to ibus for functional OSK
Date: Tue, 11 Aug 2026 10:33:01 +0000
Message-ID: <551433.patch.01431029d14c@nixpkgs.nixlore.dev>
In-Reply-To: <551433@nixpkgs.nixlore.dev>
References: <551433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551433/commits/01431029d14c8ca5867a4097de042c9911eca9de
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/phosh.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
index 36d8a6331807..a7b655d3877b 100644
--- a/nixos/modules/services/x11/desktop-managers/phosh.nix
+++ b/nixos/modules/services/x11/desktop-managers/phosh.nix
@@ -233,6 +233,12 @@ in
 
     programs.feedbackd.enable = true;
 
+    # Without this, the stevia OSK does not function when selecting text fields.
+    i18n.inputMethod = {
+      type = "ibus";
+      ibus.waylandFrontend = true;
+    };
+
     security.pam.services.phosh = { };
 
     services.graphical-desktop.enable = true;
