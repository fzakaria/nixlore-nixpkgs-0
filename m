From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: wrapped package not respecting overrides
Date: Fri, 26 Sep 2025 05:25:59 +0000
Message-ID: <446226.c3336826311@nixpkgs.nixlore.dev>
In-Reply-To: <446226@nixpkgs.nixlore.dev>
References: <446226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446226#issuecomment-3336826311
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct syntax is 

```nix
pkgs.bitwig-studio.override {
  bitwig-studio-unwrapped = pkgs.bitwig-studio-unwrapped.overrideAttrs {
    src = ...;
    version = ...;
  };
}
```

`.override` is for function args passed to `callPackage`, `.overrideAttrs` is for args passed to `mkDerivation`.
