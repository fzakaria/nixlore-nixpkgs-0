From: "entropie" <entropie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: crashes on startup
Date: Thu, 03 Sep 2026 15:02:04 +0000
Message-ID: <543013.c5527707924@nixpkgs.nixlore.dev>
In-Reply-To: <543013@nixpkgs.nixlore.dev>
References: <543013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543013#issuecomment-5527707924
X-GitHub-Login: entropie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced this with OrcaSlicer 2.4.2 and Bambu networking plugin `02.03.00.62` on NixOS. Orca reported an expired certificate and could not connect to my A1, although direct MQTT authentication worked.

`strace` shows the proprietary plugin trying to open a build-machine-specific CA path:

```text
openat(AT_FDCWD, "/home/lane.wei/dep_linux_new/usr/local/cert.pem", O_RDONLY)
    = -1 ENOENT
```

Launching Orca with the correct system trust store fixes the warning and the printer connects immediately:

```sh
SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt \
SSL_CERT_DIR=/etc/ssl/certs \
orca-slicer
```


This is my local fix right now:

    { config, pkgs, pkgsStable, lib, ... }:

    let
      orcaSlicerWithCaBundle = pkgs.symlinkJoin {
        name = "orca-slicer-with-ca-bundle";

        paths = [
          pkgs.orca-slicer
        ];

        nativeBuildInputs = [
          pkgs.makeWrapper
        ];

        postBuild = ''
          wrapProgram "$out/bin/orca-slicer" \
            --set SSL_CERT_FILE "/etc/ssl/certs/ca-bundle.crt" \
            --set SSL_CERT_DIR "/etc/ssl/certs"
        '';
      };
    in
    {
      environment.systemPackages = [
        orcaSlicerWithCaBundle

        pkgs.freecad

        (pkgs.bambu-studio.override {
          withNvidiaGLWorkaround = true;
        })
      ];
    }
