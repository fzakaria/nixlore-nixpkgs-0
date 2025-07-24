From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprsplit`
Date: Thu, 24 Jul 2025 02:07:10 +0000
Message-ID: <427149.c3111713875@nixpkgs.nixlore.dev>
In-Reply-To: <427149@nixpkgs.nixlore.dev>
References: <427149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427149#issuecomment-3111713875
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a PR upstream to solve the root problem of *current* build failures (i.e. not the bug mentioned in the OP, but a new one) https://github.com/shezdy/hyprsplit/pull/56).

In the meantime, you can use the following to work around the failure:
```nix
    plugins = [
      (inputs.hyprsplit.packages.${pkgs.system}.hyprsplit.overrideAttrs {
        version = "0.50.0"; # replace with 0.50.1 if applicable
        src = pkgs.fetchFromGitHub {
          owner = "SeraphimRP";
          repo = "hyprsplit";
          rev = "31a3d2af34150aa3b5e8957665c887d1d5023504";
          hash = "sha256-hI59fDBb9qWj0geif35cRS7l/8EB4E7BloqLUIcTHrk=";
        };
      })
    ];
```
