From: "cprice11" <cprice11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkmanager: cannot connect to WPA-EAP Wi-Fi due to /etc/ssl/certs/ca-bundle.crt being "invalid"
Date: Wed, 04 Mar 2026 02:30:33 +0000
Message-ID: <476757.c3994845089@nixpkgs.nixlore.dev>
In-Reply-To: <476757@nixpkgs.nixlore.dev>
References: <476757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476757#issuecomment-3994845089
X-GitHub-Login: cprice11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: anyone looking for a quick fix can temporarily pin to version `1.54.1` using this overlay:
```nix
modifications = final: prev: {
  networkmanager = let
    pinned = import (fetchTarball {
      url = "https://github.com/nixos/nixpkgs/archive/09b8fda8959d761445f12b55f380d90375a1d6bb.tar.gz";
      sha256 = "0333ri3rmkwlsyvbf8916psydq5i2xq0cj6iis9d6f4ghr19vbva";
    }) {system = final.stdenv.hostPlatform.system;};
  in
    pinned.networkmanager;
};
```
