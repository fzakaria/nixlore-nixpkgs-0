From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/jibri: document Chromium policy in enable option
Date: Fri, 28 Aug 2026 21:18:16 +0000
Message-ID: <557515.patch.d01bfc772941@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/d01bfc77294100cf52f5a866a04a4efda41ff9e4
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/jibri/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/jibri/default.nix b/nixos/modules/services/networking/jibri/default.nix
index 33e4435397f0..c71ebe63655f 100644
--- a/nixos/modules/services/networking/jibri/default.nix
+++ b/nixos/modules/services/networking/jibri/default.nix
@@ -91,7 +91,13 @@ let
 in
 {
   options.services.jibri = with types; {
-    enable = mkEnableOption "Jitsi BRoadcasting Infrastructure. Currently Jibri must be run on a host that is also running {option}`services.jitsi-meet.enable`, so for most use cases it will be simpler to run {option}`services.jitsi-meet.jibri.enable`";
+    enable = mkEnableOption "Jitsi BRoadcasting Infrastructure" // {
+      description = ''
+        Whether to enable Jibri.
+        Jibri must run on a host where {option}`services.jitsi-meet.enable` is enabled.
+        It installs a system-wide Chromium policy that disables security warnings for every Chromium user.
+      '';
+    };
     config = mkOption {
       type = format.type;
       default = { };
@@ -432,10 +438,6 @@ in
     environment.etc."chromium/policies/managed/managed_policies.json".text = builtins.toJSON {
       CommandLineFlagSecurityWarningsEnabled = false;
     };
-    warnings = [
-      "All security warnings for Chromium have been disabled. This is necessary for Jibri, but it also impacts all other uses of Chromium on this system."
-    ];
-
     boot = {
       extraModprobeConfig = ''
         options snd-aloop enable=1,1,1,1,1,1,1,1
