From: "robbevp" <robbevp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem-config: ruby-vips 2.3.0 support
Date: Mon, 05 Jan 2026 19:51:43 +0000
Message-ID: <472158.c3711875991@nixpkgs.nixlore.dev>
In-Reply-To: <472158@nixpkgs.nixlore.dev>
References: <472158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472158#issuecomment-3711875991
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 25.11 doesn't have ruby-vips 2.3.0
> 
> ```
> nix eval nixpkgs/release-25.11#rubyPackages.ruby-vips
> «derivation /nix/store/80m2r1r780grn3wi2z202s1w58sg7dzk-ruby3.3-ruby-vips-2.2.5.drv»
> ```

But packages/shells outside of nixpkgs can use 25.11 and ruby-vips 2.3.0 when they have their own gemfile. In one of my apps I now have the exact same override in `pkgs.bundlerEnv`, were I need to override the gemConfig:
```
pkgs.bundlerEnv rec {
  inherit ruby;
  gemfile = ./Gemfile;
  lockfile = ./Gemfile.lock;
  gemset = ./gemset.nix;
  groups = [ "default" "development" "test" "production" ];
  gemConfig = pkgs.defaultGemConfig // {
    ruby-vips = attrs: {
      postInstall = '...'; // Same fix as in this PR
    };
  };
};
