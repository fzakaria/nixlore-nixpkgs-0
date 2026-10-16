From: "Irgendeinwer" <Irgendeinwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nibbler: init at 2.5.8
Date: Fri, 16 Oct 2026 13:27:57 +0000
Message-ID: <512882.rc4295159165@nixpkgs.nixlore.dev>
In-Reply-To: <512882.patch.c004390ab6ad@nixpkgs.nixlore.dev>
References: <512882@nixpkgs.nixlore.dev> <512882.patch.c004390ab6ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512882#discussion_r4295159165
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nibbler/package.nix b/pkgs/by-name/ni/nibbler/package.nix

Add phase hooks and make directory copy safer

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/nibbler $out/bin
    cp -r files/src/* $out/share/nibbler/

    install -Dm644 files/res/nibbler.png -t $out/share/icons/hicolor/512x512/apps
    install -Dm644 files/res/nibbler.svg -t $out/share/icons/hicolor/scalable/apps
    install -Dm644 files/res/linux/nibbler.desktop -t $out/share/applications

    makeWrapper '${lib.getExe electron}' "$out/bin/nibbler" \
      --add-flags "$out/share/nibbler" \
      --inherit-argv0

    runHook postInstall
  '';
```
