From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso: re-sign with stable identifier so macOS Accessibility persists across rebuilds
Date: Tue, 21 Jul 2026 01:12:02 +0000
Message-ID: <517790.c5029065896@nixpkgs.nixlore.dev>
In-Reply-To: <517790@nixpkgs.nixlore.dev>
References: <517790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517790#issuecomment-5029065896
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing with the below, only the `/usr/bin/codesign` (with sandbox disabled) gives me sealed resources.

For example with this:

```nix
  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
    # /usr/bin/codesign -f -s - -i com.federicoterzi.espanso \
    #   "$out/Applications/Espanso.app/Contents/MacOS/espanso"
    # ${lib.getExe' darwin.sigtool "codesign"} \
    #   -f -s - -i com.federicoterzi.espanso \
    #   "$out/bin/espanso"
    ${lib.getExe rcodesign} sign \
      --binary-identifier com.federicoterzi.espanso \
      "$out/bin/espanso"
  '';
```

I get:

```
$ codesign -dvv ./result/bin/espanso
Executable=/nix/store/3v8f0fakf0zzi2abv6m5dbvzahc91hmv-espanso-2.3.0/Applications/Espanso.app/Contents/MacOS/espanso
Identifier=com.federicoterzi.espanso
Format=app bundle with Mach-O thin (arm64)
CodeDirectory v=20400 size=137010 flags=0x2(adhoc) hashes=4276+2 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
```
