From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] [mobile] wait screen: reword 20s -> 2 min
Date: Sun, 03 Aug 2025 13:22:03 +0000
Message-ID: <430636.patch.1d4e208a8bf7@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/1d4e208a8bf7418abc3277f373d44a8d36ff409e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the message in the wait screen from "This may take up to 20
seconds" to "This may take up to two minutes". That's what Mobian needs,
and with "up to" in the sentence, it's not wrong, even if the actual
time is much shorter.

Creating a config option was considered (#10), but would only add
technical debt since the wait screen is already a hack (as described in
the big comment in runPartitionJobThenLeave()).
---
 .../ca/calamares-nixos-extensions/src/modules/mobile/wait.qml   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml
index 508b2c95efda..9bf561d83a24 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/wait.qml
@@ -38,7 +38,7 @@ Page
             anchors.topMargin: 150
             wrapMode: Text.WordWrap
             text: "Formatting and mounting target partition. This may" +
-                  " take up to 20 seconds, please be patient."
+                  " take up to two minutes, please be patient."
             width: 500
         }
     }
