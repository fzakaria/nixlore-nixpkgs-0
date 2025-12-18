From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-verity-store: expose data corruption on xhci
Date: Thu, 18 Dec 2025 20:50:17 +0000
Message-ID: <469968.c3672166982@nixpkgs.nixlore.dev>
In-Reply-To: <469968@nixpkgs.nixlore.dev>
References: <469968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469968#issuecomment-3672166982
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/nixos/tests/appliance-repart-image-verity-store-usb.nix b/nixos/tests/appliance-repart-image-verity-store-usb.nix
index 33d419095ca0..d07d2fc8a59b 100644
--- a/nixos/tests/appliance-repart-image-verity-store-usb.nix
+++ b/nixos/tests/appliance-repart-image-verity-store-usb.nix
@@ -82,6 +82,7 @@
         };
         kernelParams = [
           "systemd.verity_root_options=panic-on-corruption"
+          "dm_verity.prefetch_cluster=0"
         ];
       };
```

Appears to fix the issue (this is definitely a kernel bug, somewhere in the prefetch work queue that triggers a race condition).
