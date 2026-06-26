From: "mtassemeier" <mtassemeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr: adding prjpeppercorn
Date: Fri, 26 Jun 2026 12:54:37 +0000
Message-ID: <530766.c4809770548@nixpkgs.nixlore.dev>
In-Reply-To: <530766@nixpkgs.nixlore.dev>
References: <530766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530766#issuecomment-4809770548
X-GitHub-Login: mtassemeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I noticed the missing `gmpack` binary later, too. I was not aware that it originates from the `prjpeppercorn` repo, as I mainly used the [oss-cad-suite-build](https://github.com/YosysHQ/oss-cad-suite-build) so far, which included the binary.

I managed to get it built in my dev-env with the following nix-file:
```
{
  inputs,
  pkgs,
  ...
}:
pkgs.stdenv.mkDerivation {
  pname = "gmpack";
  version = "0.12";

  src = inputs.prjpeppercorn;

  sourceRoot = "source/libgm";

  nativeBuildInputs = with pkgs; [
    cmake
    python3
  ];

  buildInputs = with pkgs; [
    boost
  ];

  cmakeFlags = [
    "-DSTATIC_BUILD=False"
  ];

  doCheck = true;

  strictDeps = true;
}
```

I am willing to integrate it into a separate package, but I am also very new to `nixpkgs` and not sure about the preferred pattern. Additionally, I had some issues building with static `boost` binding and had to disable `static_build`. So some advice would be helpful.
