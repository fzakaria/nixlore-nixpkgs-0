From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{pipewire,wireplumber}: add LADSPA plugin path setup
Date: Wed, 29 Apr 2026 02:06:09 +0000
Message-ID: <508939.c4340347261@nixpkgs.nixlore.dev>
In-Reply-To: <508939@nixpkgs.nixlore.dev>
References: <508939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508939#issuecomment-4340347261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone not knowing how to migrate to extraLadspaPackages:

```diff
diff --git a/modules/desktop.nix b/modules/desktop.nix
index 6bf2a6fd..b1f76a72 100644
--- a/modules/desktop.nix
+++ b/modules/desktop.nix
@@ -374,7 +374,7 @@
                   nodes = [ {
                     type = "ladspa";
                     name = "rnnoise";
-                    plugin = "${pkgs.rnnoise-plugin.ladspa}/lib/ladspa/librnnoise_ladspa.so";
+                    plugin = "librnnoise_ladspa";
                     label = "noise_suppressor_mono";
                     control = {
                       "VAD Threshold (%)" = 75.0;
@@ -388,6 +388,7 @@
           ];
         }))
       ];
+      extraLadspaPackages = [ pkgs.rnnoise-plugin.ladspa ];
       pulse.enable = true;
     };
```
