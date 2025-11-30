From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uzdoom: init at 4.14.3
Date: Sun, 30 Nov 2025 15:31:06 +0000
Message-ID: <466404.c3592696397@nixpkgs.nixlore.dev>
In-Reply-To: <466404@nixpkgs.nixlore.dev>
References: <466404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466404#issuecomment-3592696397
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index 9e7e44428a82..dc7fd70c9b94 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -68,9 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
     runHook preInstall

-    mkdir -p "$out/Applications"
+    mkdir -p "$out"/{Applications,bin}
     mv uzdoom.app "$out/Applications/"
-    ln -s "$out/Applications/uzdoom.app" "$out/bin/uzdoom"
+    ln -s "$out/Applications/uzdoom.app/Contents/MacOS/uzdoom" "$out/bin/uzdoom"

     runHook postInstall
   '';
```

This looks kinda correct, but I still don't know if it runs. The community builder is headless
