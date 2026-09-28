From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.lomiri-system-settings: Enable cups-pdf
Date: Mon, 28 Sep 2026 09:56:57 +0000
Message-ID: <567821.patch.1e16674361e1@nixpkgs.nixlore.dev>
In-Reply-To: <567821@nixpkgs.nixlore.dev>
References: <567821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567821/commits/1e16674361e169618b0f29e718691b9d804526ba
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can no longer see this mysterious "_tmp" printer, so explicitly enabling the virtual PDF printer instead.

No automatic check of printing functionality yet, but i clicked around in LSS and confirmed that printing the test page works now.
---
 nixos/tests/lomiri-system-settings.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index 82acd44c6d97..872309c6401a 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -29,7 +29,10 @@
         ubuntu-classic
       ];
 
-      services.printing.enable = true;
+      services.printing = {
+        enable = true;
+        cups-pdf.enable = true;
+      };
       services.upower.enable = true;
     };
 
