From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: drop the write^execute restriction
Date: Sat, 17 Oct 2026 12:05:19 +0000
Message-ID: <575222.c6233678421@nixpkgs.nixlore.dev>
In-Reply-To: <575222@nixpkgs.nixlore.dev>
References: <575222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575222#issuecomment-6233678421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain how you arrived at the W+X conclusion? 

My preference would be to open up the hardening gradually like this:

```patch
diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 7ca838b46d92..de4426459a47 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -148,6 +148,7 @@ let
   withCoralUSB = any (d: d.type == "edgetpu" && hasPrefix "usb" d.device or "") detectors;
   withCoralPCI = any (d: d.type == "edgetpu" && hasPrefix "pci" d.device or "") detectors;
   withCoral = withCoralPCI || withCoralUSB;
+  withOpenVINO = any (d: d.type == "openvino") detectors;
 in
 
 {
@@ -818,8 +819,8 @@ in
         ProtectKernelTunables = true;
         ProtectSystem = "strict";
 
-        # No JIT compilation
-        MemoryDenyWriteExecute = true;
+        # Restrict JIT compilation
+        MemoryDenyWriteExecute = !withOpenVINO;
 
         # No ABI personality changes
         LockPersonality = true;
```

In any case, when allowing `MemoryDenyWriteExecvute=` I recommend doing it explicitly with a comment to explain why it is required rather than remove it completely.
