From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl: pkgsStatic.curl produces dynamically-linked curl
Date: Fri, 26 Jun 2026 13:50:39 +0000
Message-ID: <535152.c4810184634@nixpkgs.nixlore.dev>
In-Reply-To: <535152@nixpkgs.nixlore.dev>
References: <535152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535152#issuecomment-4810184634
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
puna@Carlos:~/Development/nixpkgs
↪ nom-build --no-out-link --max-jobs 1 --cores 40 'https://github.com/NixOS/nixpkgs/archive/9ae611a455b90cf061d8f332b977e387bda8e1ca.tar.gz' -A pkgsStatic.curl
Finished at 15:25:29 after 1s
/nix/store/6frpwb5g99f16fy5jm0hq7nwap8cq7ll-curl-static-x86_64-unknown-linux-musl-8.20.0-bin

puna@Carlos:~/Development/nixpkgs
↪ file /nix/store/6frpwb5g99f16fy5jm0hq7nwap8cq7ll-curl-static-x86_64-unknown-linux-musl-8.20.0-bin/bin/curl
/nix/store/6frpwb5g99f16fy5jm0hq7nwap8cq7ll-curl-static-x86_64-unknown-linux-musl-8.20.0-bin/bin/curl: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, BuildID[sha1]=a888ff9f2530d49b557f9ce64dc5def01cc5ff66, not stripped

puna@Carlos:~/Development/nixpkgs
↪ env LANG=C ldd /nix/store/6frpwb5g99f16fy5jm0hq7nwap8cq7ll-curl-static-x86_64-unknown-linux-musl-8.20.0-bin/bin/curl
	not a dynamic executable
```

The package itself builds statically, so this seems to be an issue with `mkShell`.

Figuring out the underlying reason would be nice, but I don't have any insight on this. As a workaround, you can use `shellHook` to manually prefix `PATH` with the static version:

```nix
# curl-workaround.nix
let
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/9ae611a455b90cf061d8f332b977e387bda8e1ca.tar.gz";
    sha256 = "sha256:1znw228lgab6jw7kqsd2vvcryp0wsg2714p33lg74zm5ffaidpwr";
  }) { };
in
pkgs.mkShell {
  shellHook = ''
    export PATH=${pkgs.lib.strings.makeBinPath [ pkgs.pkgsStatic.curl ]}:$PATH
  '';
}
```

```
↪ nix-shell --run 'which curl' ./curl-workaround.nix 
/nix/store/6frpwb5g99f16fy5jm0hq7nwap8cq7ll-curl-static-x86_64-unknown-linux-musl-8.20.0-bin/bin/curl
```
