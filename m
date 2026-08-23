From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Sun, 23 Aug 2026 12:28:01 +0000
Message-ID: <504200.c5385995816@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-5385995816
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works now.
You can also configure plugins.

 ```nix
    plugins = with pkgs.bulwark-plugins; [
      {
        package = pgp-true-end-to-end;
      }
      {
        package = spam-score;
        forceEnabled = true;
      }
      {
        package = external-link-warning;
        config.trustedDomains = "example.com";
      }
    ];
```
