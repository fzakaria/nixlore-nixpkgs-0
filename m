From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matter-server: Crash on startup
Date: Mon, 09 Nov 2026 23:03:55 +0000
Message-ID: <557643.c6753837962@nixpkgs.nixlore.dev>
In-Reply-To: <557643@nixpkgs.nixlore.dev>
References: <557643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557643#issuecomment-6753837962
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a regression for me when upgrading NixOS from 26.05 stable. It's caused by https://github.com/pyca/cryptography/commit/f2c24fa579ed80b0eaa8a62824d4b18a7ff5a6e9. There's an upstream issue by someone else who was broken by this change: https://github.com/pyca/cryptography/issues/15782.

Since the offending commit still reverts cleanly, I have this in an overlay as a workaround (this avoids rebuild all other `cryptography` reverse dependencies):
```nix

    python-matter-server =                                                                
      let
        cryptography = prev.cryptography.overridePythonAttrs (prev: {
          patches = prev.patches or [ ] ++ [                                              
            patches/0001-Revert-remove-null-params-parsing-workaround-14999.patch
          ];
        });                                                                               
      in                                     
      prev.python-matter-server.override {                                                
        inherit cryptography;
                                             
        home-assistant-chip-core = prev.home-assistant-chip-core.override {
          inherit cryptography;
        };                         
      };                  

```

Since it seems `cryptography` upstream is really intent on breaking their users here, maybe this revert should be done in the `python-matter-server` package, since everyone who runs it will need this workaround? I know `python-matter-server` is deprecated, but it is still packaged and has users.
