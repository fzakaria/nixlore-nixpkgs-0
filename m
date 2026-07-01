From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.esphome: add canExecute check to argcomplete
Date: Wed, 01 Jul 2026 10:27:21 +0000
Message-ID: <537354.patch.8dd78523153c@nixpkgs.nixlore.dev>
In-Reply-To: <537354@nixpkgs.nixlore.dev>
References: <537354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537354/commits/8dd78523153c57bf0bcc01de028dbaeb862c02c8
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/esphome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/esphome/default.nix b/pkgs/development/python-modules/esphome/default.nix
index 395d41f366c0..094308235c92 100644
--- a/pkgs/development/python-modules/esphome/default.nix
+++ b/pkgs/development/python-modules/esphome/default.nix
@@ -206,7 +206,7 @@ buildPythonPackage (finalAttrs: {
     let
       register-python-argcomplete = lib.getExe' argcomplete "register-python-argcomplete";
     in
-    ''
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd esphome \
         --bash <(${register-python-argcomplete} -s bash $out/bin/esphome) \
         --fish <(${register-python-argcomplete} -s fish $out/bin/esphome) \
