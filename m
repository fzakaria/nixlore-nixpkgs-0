From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.3.2 -> 1.4.1
Date: Sat, 01 Nov 2025 18:26:39 +0000
Message-ID: <451032.c3476651519@nixpkgs.nixlore.dev>
In-Reply-To: <451032@nixpkgs.nixlore.dev>
References: <451032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451032#issuecomment-3476651519
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change updates tauri config to work with the new internal identifier (`io.github.CyberTimon.rapidraw` instead of `com.rapidraw.app`). Furthermore, it also fixes the linux build for me.
```diff
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 28a916ac6885..c15bf2e3f66c 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -104,7 +104,11 @@ rustPlatform.buildRustPackage (finalAttrs: {

     # Configure Tauri to use lowercase binary name
     substituteInPlace src-tauri/tauri.conf.json \
-      --replace '  "identifier": "com.rapidraw.app",' '  "identifier": "com.rapidraw.app", "mainBinaryName": "rapidraw",'
+      --replace-fail '  "identifier": "io.github.CyberTimon.RapidRAW",' '  "identifier": "io.github.CyberTimon.RapidRAW", "mainBinaryName": "rapidraw",'
+
+    # Disable downloading of ONNX runtime library this is correctly linked during postInstall
+    substituteInPlace src-tauri/build.rs \
+      --replace-fail 'if !is_valid' 'if false'
   '';

   dontWrapGApps = true;
```

Another note: Version 1.4.3 is now released, so might as well include it in this PR.
