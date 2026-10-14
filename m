From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-telegram-bot: fix license
Date: Wed, 14 Oct 2026 11:39:16 +0000
Message-ID: <573978.patch.a7889fb3e435@nixpkgs.nixlore.dev>
In-Reply-To: <573978@nixpkgs.nixlore.dev>
References: <573978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573978/commits/a7889fb3e435200b15c320e3cc2bafe511c6ccf0
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../python-modules/python-telegram-bot/default.nix         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index 97a39b39cba5..93956d2d3702 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -133,7 +133,12 @@ buildPythonPackage rec {
     description = "Python library to interface with the Telegram Bot API";
     homepage = "https://python-telegram-bot.org";
     changelog = "https://github.com/python-telegram-bot/python-telegram-bot/blob/${src.tag}/CHANGES.rst";
-    license = lib.licenses.lgpl3Only;
+    license =
+      with lib.licenses;
+      OR [
+        lgpl3Plus
+        gpl3Only
+      ];
     maintainers = with lib.maintainers; [
       veprbl
       pingiun
