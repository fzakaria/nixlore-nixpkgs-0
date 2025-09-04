From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/53] home-assistant: pin python-roborock to pytest-asyncio_0
Date: Thu, 04 Sep 2025 14:04:25 +0000
Message-ID: <440176.patch.324ce9ed4086@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/324ce9ed4086c5e8d42a495b788e7492abc675c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index fb37253dc9df..6fceb4737336 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -282,16 +282,20 @@ let
         doCheck = false;
       });
 
-      python-roborock = super.python-roborock.overridePythonAttrs rec {
-        version = "2.18.2";
-
-        src = fetchFromGitHub {
-          owner = "Python-roborock";
-          repo = "python-roborock";
-          tag = "v${version}";
-          hash = "sha256-7xcw1jNCDapHjH1YVB5NW7jxMyb8Raf8HuTnWf2vdFo=";
-        };
-      };
+      python-roborock =
+        (super.python-roborock.override {
+          pytest-asyncio = self.pytest-asyncio_0;
+        }).overridePythonAttrs
+          rec {
+            version = "2.18.2";
+
+            src = fetchFromGitHub {
+              owner = "Python-roborock";
+              repo = "python-roborock";
+              tag = "v${version}";
+              hash = "sha256-7xcw1jNCDapHjH1YVB5NW7jxMyb8Raf8HuTnWf2vdFo=";
+            };
+          };
 
       python-telegram-bot = super.python-telegram-bot.overridePythonAttrs (oldAttrs: rec {
         version = "21.5";
