From: "AleAndForCode" <AleAndForCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sat, 22 Nov 2025 21:10:24 +0000
Message-ID: <456881.c3567051951@nixpkgs.nixlore.dev>
In-Reply-To: <456881@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#issuecomment-3567051951
X-GitHub-Login: AleAndForCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else is blocked by this, here's a workaround I've been using successfully. It defines a custom Electrum package (version 4.6.2) until the PR is merged.

Just add this to your NixOS configuration or Home-Manager conf:
```
let
  electrum-version = "4.6.2";
  electrum-custom = pkgs.unstable.electrum.overridePythonAttrs (old: rec {
    version = electrum-version;
    src = pkgs.fetchurl {
      url = "https://download.electrum.org/${electrum-version}/Electrum-${electrum-version}.tar.gz";
      hash = "sha256-ZrwzAeeMNrs6KzLGDg5oBF7E+GGLYCVczO6R18TKRuE=";
    };
    dependencies = with pkgs.unstable.python3.pkgs; [
      aiohttp
      aiohttp-socks
      aiorpcx
      attrs
      bitstring
      cryptography
      dnspython
      jsonrpclib-pelix
      matplotlib
      pbkdf2
      protobuf
      pysocks
      qrcode
      requests
      certifi
      jsonpatch
      electrum-aionostr
      electrum-ecc
      cbor2
      pyserial
      pyqt6
      qdarkstyle
    ];
  });
in
{
...
packages = with pkgs; [
      electrum-custom
]
...
}
```
