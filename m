From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluux-messenger: init at 0.16.0
Date: Mon, 15 Jun 2026 12:27:31 +0000
Message-ID: <531678.c4707916884@nixpkgs.nixlore.dev>
In-Reply-To: <531678@nixpkgs.nixlore.dev>
References: <531678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531678#issuecomment-4707916884
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada In case you are still interested in the one-line change of cargo-tauri, this is the patch, but I don't have the resources to check if everything builds:
```patch
diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
index ecc9c9b024a1..e12aa615247f 100644
--- a/pkgs/by-name/ca/cargo-tauri/hook.nix
+++ b/pkgs/by-name/ca/cargo-tauri/hook.nix
@@ -67,7 +67,7 @@ makeSetupHook {
 
         linux = ''
           mkdir -p $out
-          mv "$targetDir"/bundle/deb/*/data/usr/* $out/
+          mv -t "$out/" "$targetDir"/bundle/deb/*/data/usr/*
         '';
       }
       .${kernelName} or (throw "${kernelName} is not supported by cargo-tauri.hook");
```
