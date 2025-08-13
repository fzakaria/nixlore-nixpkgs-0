From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vuls: init
Date: Wed, 13 Aug 2025 22:23:40 +0000
Message-ID: <429283.r3117853586@nixpkgs.nixlore.dev>
In-Reply-To: <429283@nixpkgs.nixlore.dev>
References: <429283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429283#pullrequestreview-3117853586
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The current default module configuration fails because port is an integer, the `toString` suggestion fixes this:
```
       … while evaluating a path segment
         at /nix/store/y0ny4hpb9hybz0q3098i9bx6gvkd2ncr-source/nixos/modules/security/vuls.nix:45:42:
           44|           ${pkgs.vuls}/bin/vuls server \                                                                                 
           45|             -listen=${cfg.listenAddress}:${cfg.port}
             |                                          ^
           46|         '';      
                                                                                                                                        
       error: cannot coerce an integer to a string: 5515
```

Besides this, the service fails to start because a `config.toml` is needed for Vuls to actually run. We should either build this config.toml within the module or at the very least allow a user to specify a config location so they can provide their own.

I've also left two minor typo suggestions.
