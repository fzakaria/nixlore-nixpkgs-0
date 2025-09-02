From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfrida-core: init at 17.2.17
Date: Tue, 02 Sep 2025 23:01:21 +0000
Message-ID: <439737.c3247059952@nixpkgs.nixlore.dev>
In-Reply-To: <439737@nixpkgs.nixlore.dev>
References: <439737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439737#issuecomment-3247059952
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested using a flake like this, and built a go project that makes use of the frida go bindings.

```
{

    inputs = {
        nixpkgs.url = "github:nilathedragon/nixpkgs/init-libfrida-core";
        utils.url = "github:numtide/flake-utils";
    };

    outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem (system: 
        let
            pkgs = import nixpkgs { inherit system; };
        in 
        {
            devShells.default = pkgs.mkShell {
                CGO_CFLAGS="-Wno-error=incompatible-pointer-types";
                packages = with pkgs; [
                    go
                    pkg-config
                    libfrida-core
                ];
            };
        }
    );
}
```
