From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: remove activation script
Date: Mon, 22 Dec 2025 15:34:36 +0000
Message-ID: <473319.c3682590722@nixpkgs.nixlore.dev>
In-Reply-To: <473319@nixpkgs.nixlore.dev>
References: <473319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473319#issuecomment-3682590722
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp I actually just tested removing the dispatcher path altogether, and since the new scion tooling doesn't use the dispatcher, nothing is impacted, so to really test this PR we have to go back to when SCION was introduced into nixpkgs and run the test there

```diff
diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
index f10c04ab37f5..4bed3ec2b5c2 100644
--- a/nixos/modules/services/networking/scion/scion-dispatcher.nix
+++ b/nixos/modules/services/networking/scion/scion-dispatcher.nix
@@ -51,13 +51,6 @@ in
     # Needed for group ownership of the dispatcher socket
     users.groups.scion = { };
 
-    # scion programs hardcode path to dispatcher in /run/shm, and is not
-    # configurable at runtime upstream plans to obsolete the dispatcher in
-    # favor of an SCMP daemon, at which point this can be removed.
-    system.activationScripts.scion-dispatcher = ''
-      ln -sf /dev/shm /run/shm
-    '';
-
     systemd.services.scion-dispatcher = {
       description = "SCION Dispatcher";
       after = [ "network-online.target" ];
```
