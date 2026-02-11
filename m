From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: 5.3.7 -> 6.4.1
Date: Wed, 11 Feb 2026 01:40:36 +0000
Message-ID: <488653.c3881650329@nixpkgs.nixlore.dev>
In-Reply-To: <488653@nixpkgs.nixlore.dev>
References: <488653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488653#issuecomment-3881650329
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the Homebrew Cask and they're not using the DMG distribution. [They're using the ZIP distribution](https://github.com/Homebrew/homebrew-cask/blob/a283d32dde9aabcfe41043fb2bfa4b1e73d747ea/Casks/b/bartender.rb#L5C8-L5C103). Modified the derivation and it works well for me, no provenance files:
```nix

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "bartender";
  version = "6.3.1";

  src = fetchzip {
    url = "https://www.macbartender.com/B2/updates/${
      builtins.replaceStrings [ "." ] [ "-" ] finalAttrs.version
    }/Bartender%20${lib.versions.major finalAttrs.version}.zip";
    hash = "sha256-Xh7Pjt6d5/bA2u+myHfOKm92L1TlPK2F8GynH7xbPXY=";
  };

  dontPatch = true;
  dontConfigure = true;
  dontBuild = true;
  dontFixup = true;

  appName = "Bartender ${lib.versions.major finalAttrs.version}.app";

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/Applications/${finalAttrs.appName}"
    cp -R . "$out/Applications/${finalAttrs.appName}"

    runHook postInstall
  '';

  # ...
})
```
https://github.com/user-attachments/assets/9e42636e-e254-4bc6-8f0e-d65ce3fa7254

Do you mind switching to ZIP and updating to 6.4.1?
