From: "binsky08" <binsky08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron_43: applications missing system tray icon
Date: Mon, 31 Aug 2026 09:17:47 +0000
Message-ID: <556106.c5476295325@nixpkgs.nixlore.dev>
In-Reply-To: <556106@nixpkgs.nixlore.dev>
References: <556106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556106#issuecomment-5476295325
X-GitHub-Login: binsky08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs electron_43 is 43.4.1 at the moment; tray icons are broken until 43.5.0 (https://github.com/electron/electron/pull/53215)

With unsatble / x86_64-linux, overriding it locally works for me, like with vesktop :)

```nix
nixpkgs.overlays = [
  (final: prev:
  let
    # nixpkgs electron_43 is 43.4.1; tray icons are broken until 43.5.0 (https://github.com/electron/electron/pull/53215)
    electronZip =
      {
        x86_64-linux = {
          tag = "linux-x64";
          hash = "sha256-PZP7C5UX/NdBB8Yo9hmQv/YNPCVDaUwosmse94uA3vE=";
        };
      }
      .${prev.stdenv.hostPlatform.system};
    electron_43_5 = prev.electron_43-bin.overrideAttrs {
      version = "43.5.0";
      src = prev.fetchurl {
        url = "https://github.com/electron/electron/releases/download/v43.5.0/electron-v43.5.0-${electronZip.tag}.zip";
        inherit (electronZip) hash;
      };
    };
  in
  {
    # electron 43.5.0 restores the tray
    vesktop-custom = (prev.vesktop.override {
      electron_43 = electron_43_5;
    });
  })
];
```
