From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:32 +0000
Message-ID: <568040.patch.8c9b9c2ab5f9@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040/commits/8c9b9c2ab5f92c458fed4cc0437961b9791fe946
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/browser.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 269f858ef235..6f289f7dcfca 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -122,5 +122,11 @@ mkChromiumDerivation (base: rec {
       "x86_64-linux"
     ];
     timeout = 172800; # 48 hours (increased from the Hydra default of 10h)
+    identifiers.cpeParts = {
+      vendor = "google";
+      product = "chrome";
+      version = base.version;
+      update = "*";
+    };
   };
 })
