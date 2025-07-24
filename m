From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: rendered submodule docs include class
Date: Thu, 24 Jul 2025 14:14:12 +0000
Message-ID: <428037.c3113641217@nixpkgs.nixlore.dev>
In-Reply-To: <428037@nixpkgs.nixlore.dev>
References: <428037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428037#issuecomment-3113641217
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be markdown yet.
```diff
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
index 136ed5102e1a..919810e488e7 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
@@ -69,7 +69,7 @@ in
 
         For the exhaustive list of settings, see <https://docs.hercules-ci.com/hercules-ci/reference/agent-config/>.
       '';
-      type = types.submoduleWith { modules = [ settingsModule ]; };
+      type = types.submoduleWith { modules = [ settingsModule ]; class = "herculesCISettings"; };
     };
 
     /*
diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix
index a2e2f5d13d68..3731f3b22de7 100644
--- a/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix
+++ b/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix
@@ -17,7 +17,7 @@ let
       ...
     }:
     {
-      freeformType = format.type;
+#      freeformType = format.type;
       options = {
         apiBaseUrl = mkOption {
           description = ''
           
```
```bash
nix-build nixos/release.nix -A manualHTML.x86_64-linux

```
