From: "nick" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/llama-cpp: improve cli to commandline handling
Date: Tue, 08 Sep 2026 19:46:53 +0000
Message-ID: <561399.patch.d38d1c0ce5a8@nixpkgs.nixlore.dev>
In-Reply-To: <561399@nixpkgs.nixlore.dev>
References: <561399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561399/commits/d38d1c0ce5a81c6738caf3ed0e8bce2c7eb8522c
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 80a6ab17b0ce..45eaae619f69 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -111,7 +111,13 @@ in
         ExecStart = toString [
           (lib.getExe' cfg.package "llama-server")
           (lib.cli.toCommandLine (optionName: {
-            option = if builtins.stringLength optionName > 1 then "--${optionName}" else "-${optionName}";
+            option =
+              if lib.hasPrefix "-" optionName then
+                optionName
+              else if builtins.stringLength optionName > 1 then
+                "--${optionName}"
+              else
+                "-${optionName}";
             sep = " ";
             explicitBool = false;
             formatArg = lib.generators.mkValueStringDefault { };
