From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitsas: 5.11.1 -> 5.12
Date: Wed, 02 Dec 2026 14:30:18 +0000
Message-ID: <596623.rc4771123440@nixpkgs.nixlore.dev>
In-Reply-To: <596623.patch.04b78ef22436@nixpkgs.nixlore.dev>
References: <596623@nixpkgs.nixlore.dev> <596623.patch.04b78ef22436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596623#discussion_r4771123440
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix

```suggestion
installPhase =
"runHook preInstall" + 
lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/Applications
     mv kitsas.app $out/Applications
   ''
+ lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     install -Dm755 kitsas -t $out/bin
     install -Dm644 ../kitsas.svg -t $out/share/icons/hicolor/scalable/apps
     install -Dm644 ../kitsas.png -t $out/share/icons/hicolor/256x256/apps
     install -Dm644 ../kitsas.desktop -t $out/share/applications
   ''
 + "runHook postInstall";
```
might need formatting
