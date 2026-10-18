From: "dmcardle" <dmcardle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js-server: 3.10.1 -> 3.11.0
Date: Sun, 18 Oct 2026 16:23:45 +0000
Message-ID: <575316.c6252246566@nixpkgs.nixlore.dev>
In-Reply-To: <575316@nixpkgs.nixlore.dev>
References: <575316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575316#issuecomment-6252246566
X-GitHub-Login: dmcardle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until #563548 is merged, I've been doing this in my configuration.nix:

```diff
 let
+  patched-zwave-js-server = pkgs.zwave-js-server.overrideAttrs (oldAttrs: rec {
+    version = "3.11.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "zwave-js";
+      repo = "zwave-js-server";
+      rev = version;
+      hash = "sha256-BX6q7rcw4ib+JUWj4Nuh2OF9E1xwbaa7GFleaQ6NSqI=";
+    };
+    npmDeps = pkgs.fetchNpmDeps {
+      inherit src;
+      hash = "sha256-aauTtyRgz2XJYMMMvW2tSPeZPSVRjOJG3xBR7MuSLME=";
+    };
+  });
 in
 {
   services.zwave-js = {
+    package = patched-zwave-js-server;
     enable = true;
     serialPort = "/dev/serial/by-id/usb-Zooz_800_Z-Wave_Stick_533D004242-if00";
     port = 3062;
     secretsConfigFile = "/srv/secrets/zwave-js/zwave-js-keys.json";
     extraFlags = [ "--disable-dns-sd" ];
   };
```
