From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hddtemp: allow to use shell wildcards & eval when building a list of drives to monitor
Date: Sun, 18 Oct 2026 20:28:36 +0000
Message-ID: <566889.c6254766555@nixpkgs.nixlore.dev>
In-Reply-To: <566889@nixpkgs.nixlore.dev>
References: <566889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566889#issuecomment-6254766555
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not the package, I am mentioning the hddfancontrol option that passes through to the hddtemp option;

```diff
diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
index e6f80950b91b..16d2646fcefa 100644
--- a/nixos/modules/services/hardware/hddfancontrol.nix
+++ b/nixos/modules/services/hardware/hddfancontrol.nix
@@ -62,7 +62,7 @@ in
                   '';
                   example = [
                     "/dev/sda"
-                    "`find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \"`"
+                    "$(find /dev/disk/by-id -name \"scsi*\" -and -not -name \"*-part*\" -printf \"%p \")"
                   ];
                 };
 
```
