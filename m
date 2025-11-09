From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuda_compat: failed to build after nixpkgs update
Date: Sun, 09 Nov 2025 23:29:04 +0000
Message-ID: <458799.c3508943139@nixpkgs.nixlore.dev>
In-Reply-To: <458799@nixpkgs.nixlore.dev>
References: <458799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458799#issuecomment-3508943139
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to chime in that `allowUnsupportedSystem = true;` also caused this error for me on a recent commit to master. And that removing `allowUnsupportedSystem = true;` fixed it for me. 

```sh
nix build --expr 'let nixpkgs = builtins.getFlake "github:NixOS/nixpkgs/9967182c2d4b41d6e66fe16b547a65697c27601e"; in
let
  pkgs = import nixpkgs {
    localSystem = "x86_64-linux";
    hostPlatform = {
      system = "x86_64-linux";
    };
    targetPlatform = {
      system = "x86_64-linux";
    };
    config = {
      cudaSupport = true;
      allowUnfree = true;
      allowUnsupportedSystem = true;
    };
  };
in
pkgs.sunshine
'
```

In particular this fails, but if the `allowUnsupportedSystem = true;` is removed, the build succeeds. This doesn't seem to be anything new, but I figure that the reproduction might be helpful.
