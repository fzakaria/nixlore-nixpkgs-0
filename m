From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] discord: force legacy updater and skip module updates on Darwin
Date: Mon, 15 Jun 2026 21:15:03 +0000
Message-ID: <532084.patch.fac903b4e0c5@nixpkgs.nixlore.dev>
In-Reply-To: <532084@nixpkgs.nixlore.dev>
References: <532084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532084/commits/fac903b4e0c5ffb18dccbba7bb381f73482898b4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/disable-breaking-updates.py      | 2 ++
 .../networking/instant-messengers/discord/wrapper.nix           | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py b/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py
index dba9a493e912..c8491f925376 100644
--- a/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py
+++ b/pkgs/applications/networking/instant-messengers/discord/disable-breaking-updates.py
@@ -45,6 +45,8 @@ else:
     settings = {}
 
 required_settings = {"SKIP_HOST_UPDATE": True}
+if sys.platform == "darwin":
+    required_settings["USE_NEW_UPDATER"] = False
 if "@skipModuleUpdate@" == "true":
     required_settings["SKIP_MODULE_UPDATE"] = True
 
diff --git a/pkgs/applications/networking/instant-messengers/discord/wrapper.nix b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
index 455ee20d4ec7..8f4926769c41 100644
--- a/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/wrapper.nix
@@ -98,7 +98,7 @@ let
       {
         pythonInterpreter = python3.interpreter;
         configDirName = lib.toLower binaryName;
-        skipModuleUpdate = lib.boolToString withOpenASAR;
+        skipModuleUpdate = "true";
         meta.mainProgram = "disable-breaking-updates.py";
       }
       ''
