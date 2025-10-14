From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: unityhub-fhs-env causes font rendering issues
Date: Tue, 14 Oct 2025 13:16:54 +0000
Message-ID: <437455.c3401767353@nixpkgs.nixlore.dev>
In-Reply-To: <437455@nixpkgs.nixlore.dev>
References: <437455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437455#issuecomment-3401767353
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who might be having this issue (might just be me) 🥹, I implemented the following workaround that should be minimal headaches:

```nix
pkgs.unityhub.override {
  buildFHSEnv =
    args:
    let
      excludedPackages = [
        "corefonts"
        "dejavu-fonts"
        "liberation-fonts"
      ];
      filterPackages = lib.filter (package: !(lib.elem package.pname excludedPackages));
      filteredMultiPkgs = pkgs: filterPackages (args.multiPkgs pkgs);
    in
    pkgs.buildFHSEnv (args // { multiPkgs = filteredMultiPkgs; });
};
```
