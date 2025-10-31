From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: fix build on darwin
Date: Fri, 31 Oct 2025 08:37:17 +0000
Message-ID: <457144.c3471887899@nixpkgs.nixlore.dev>
In-Reply-To: <457144@nixpkgs.nixlore.dev>
References: <457144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457144#issuecomment-3471887899
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this fix. I'm slightly unhappy about the consequence that many older devices won't be able to run mpd any more, but that is precisely something that many people repurpose them for.

Can you check if this alternative workaround also fixes the build:
```diff
diff --git i/pkgs/by-name/mp/mpd/package.nix w/pkgs/by-name/mp/mpd/package.nix
index 3bcc8851ae0a..14f600a77a12 100644
--- i/pkgs/by-name/mp/mpd/package.nix
+++ w/pkgs/by-name/mp/mpd/package.nix
@@ -234,7 +234,13 @@ stdenv.mkDerivation (finalAttrs: {
         substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
           --replace kAudioObjectPropertyElement{Main,Master} \
           --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
-      '';
+      ''
+    +
+      lib.optionalString
+        (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "13.3")
+        ''
+          sed -i "/subdir('time')/d" test/meson.build
+        '';

   # Otherwise, the meson log says:
   #
```

In case it won't I will approve your change to set the deployment target.
