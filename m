From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.21 -> 2025.21.1
Date: Wed, 05 Nov 2025 16:53:47 +0000
Message-ID: <458682.r3423266530@nixpkgs.nixlore.dev>
In-Reply-To: <458682@nixpkgs.nixlore.dev>
References: <458682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458682#pullrequestreview-3423266530
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

"Hello, world!" works on `aarch64-darwin` :)

Expand to see the `flake.nix`.
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/ee1aa6f556f431800eb145b20e902a840c8c79b5";
  };
  outputs =
    { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs { inherit system; };
      helloSlang = pkgs.writeText "hello.slang" ''
        export __extern_cpp int main()
        {
            printf("Hello, world!\n");
            return 0;
        }
      '';
    in
    {
      packages.${system}.default =
        pkgs.runCommand "hello"
          {
            buildInputs = [
              pkgs.shader-slang
              pkgs.stdenv.cc
            ];
          }
          ''
            mkdir -p $out/bin
            export CPLUS_INCLUDE_PATH=${pkgs.unordered_dense}/include/ankerl
            slangc ${helloSlang} -target executable -o $out/bin/hello
          '';
    };
}
```
@niklaskorz I apologize for not yet adding this as an automated test like we discussed in https://github.com/NixOS/nixpkgs/pull/452752#pullrequestreview-3347234593; it's still on my todo list.

Reviewed-by: samestep <samestep@users.noreply.github.com>
