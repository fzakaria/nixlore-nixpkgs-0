From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anubis: make all instances part of a system slice
Date: Wed, 20 May 2026 15:09:25 +0000
Message-ID: <522265.patch.6c0944bdc06c@nixpkgs.nixlore.dev>
In-Reply-To: <522265@nixpkgs.nixlore.dev>
References: <522265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522265/commits/6c0944bdc06c6c9a31ebe6f4fc2cd0fb842eb2be
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps with resource management, and just makes things a bit cleaner and
more idiomatic, since generally slices are used to manage groups of
related processes
---
 nixos/modules/services/networking/anubis.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index 5c207a27ec25..08f8e8bc87d9 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -374,6 +374,10 @@ in
       anubis = { };
     };
 
+    systemd.slices.system-anubis = {
+      description = "Anubis AI Firewall System Slice";
+      documentation = [ "https://anubis.techaro.lol" ];
+    };
     systemd.services = lib.mapAttrs' (
       name: instance:
       lib.nameValuePair "${instanceName name}" {
@@ -396,6 +400,7 @@ in
         );
 
         serviceConfig = {
+          Slice = "system-anubis.slice";
           User = instance.user;
           Group = instance.group;
           DynamicUser = true;
