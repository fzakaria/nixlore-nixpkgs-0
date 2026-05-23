From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumno: 0.1.3 -> 0.1.4
Date: Sat, 23 May 2026 10:02:02 +0000
Message-ID: <523297.patch.48f0421f4b06@nixpkgs.nixlore.dev>
In-Reply-To: <523297@nixpkgs.nixlore.dev>
References: <523297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523297/commits/48f0421f4b06adc421bc0cb65f60bad57592418f
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 nixos/modules/services/misc/rumno.nix | 6 +++---
 pkgs/by-name/ru/rumno/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/rumno.nix b/nixos/modules/services/misc/rumno.nix
index d0c07e460f67..e34f3b53b0ed 100644
--- a/nixos/modules/services/misc/rumno.nix
+++ b/nixos/modules/services/misc/rumno.nix
@@ -38,9 +38,9 @@ in
       after = [ "graphical-session-pre.target" ];
 
       serviceConfig = {
-        Type = "dbus";
-        BusName = "de.rumno.v1";
-        ExecStart = "${cfg.package}/bin/rumno daemon --foreground ${lib.escapeShellArgs cfg.extraArgs}";
+        Type = "forking";
+        PIDFile = "/tmp/rumno/rumno.pid";
+        ExecStart = lib.escapeShellArgs ([ "${cfg.package}/bin/rumno-background" ] ++ cfg.extraArgs);
         Restart = "on-failure";
         RestartSec = 1;
 
diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 8a69ddced2df..39bf4d7e8b3b 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumno";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitLab {
     owner = "ivanmalison";
     repo = "rumno";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vR6+dNq0sdVtzdBL6GTzqAhl0fE6ulF6UCqIH1fSte4=";
+    hash = "sha256-81apQdjeVud7/2w5ZaacvqMG+MGGhk3XhhRiRfD5VFk=";
   };
 
-  cargoHash = "sha256-1FyDMdOO7m6y2oX/+VH5LxBwimz7fXM59eOeiffBnOI=";
+  cargoHash = "sha256-7OI5t2sX4xNljcIMzynpqncPvhn9Pu65G0/JIzxGnEQ=";
 
   nativeBuildInputs = [
     pkg-config
