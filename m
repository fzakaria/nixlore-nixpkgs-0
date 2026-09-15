From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Add `useDefaultCache` option to control using cache.nixos.org
Date: Tue, 15 Sep 2026 18:49:35 +0000
Message-ID: <558529.c5686188762@nixpkgs.nixlore.dev>
In-Reply-To: <558529@nixpkgs.nixlore.dev>
References: <558529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558529#issuecomment-5686188762
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah. Making all downstream consumers use mkForce doesn't compose well.

Possible:
```
  {
    options.nix.settings.substituters = lib.mkOption {
      apply = builtins.filter (u: u != "https://cache.nixos.org/");
    };
  }
```
