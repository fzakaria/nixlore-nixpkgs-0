From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] modemmanager: update to 1.24.2
Date: Sun, 14 Dec 2025 09:03:09 +0000
Message-ID: <470554.c3650510239@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554#issuecomment-3650510239
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me = idiot.

Was attempting to test this in my nix deploy using a nixpkgs overlay. Of course that was going to cause problems.

Don't need to use an overlay, just need to set `networking.modemmanager.package`. That way the depends don't get rebuilt.

```nix
diff --git a/machines/firebrat/configuration.nix b/machines/firebrat/configuration.nix
index 7d96e20391..ebdc0face7 100644
--- a/machines/firebrat/configuration.nix
+++ b/machines/firebrat/configuration.nix
@@ -8,6 +8,16 @@
 }:
 let
   unlock_script = pkgs.writeShellScript "14c3" (builtins.readFile ../../files/14c3);
+  modemmanager = pkgs.modemmanager.overrideAttrs (old: rec {
+    version = "1.24.2";
+    src = pkgs.fetchFromGitLab {
+      domain = "gitlab.freedesktop.org";
+      owner = "mobile-broadband";
+      repo = "ModemManager";
+      rev = version;
+      hash = "sha256-rBLOqpx7Y2BB6/xvhIw+rDEXsLtePhHLBvfpSuJzQik=";
+    };
+  });
 in
 {
   imports = [
@@ -41,6 +51,7 @@
       path = "${unlock_script}";
     }
   ];
+  networking.modemmanager.package = modemmanager;
```

Can confirm now that this works fine, which I guess means I can continue using nixos 25.11.

But would be good if this could get fixed in nixos unstable properly. Not sure about back-porting to 25.11 though.
