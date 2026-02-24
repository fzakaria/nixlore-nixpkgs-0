From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: 0.5.1 -> 0.6.0
Date: Tue, 24 Feb 2026 18:43:45 +0000
Message-ID: <463640.c3954012837@nixpkgs.nixlore.dev>
In-Reply-To: <463640@nixpkgs.nixlore.dev>
References: <463640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463640#issuecomment-3954012837
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has this been tested by anyone?

I tested the other PR (https://github.com/NixOS/nixpkgs/pull/491446/changes) which has the same dchanges  via a flake to the PR. It worked, but I got an issue with my saved settings for maubot:

```
  File "/nix/store/49ga2v9h5f0ffn3b2l8px63p19fmnwrb-maubot-with-plugins-0.6.0/lib/python3.13/site-packages/maubot/client.py", line 227, in start
    await self._start(try_n)
  File "/nix/store/49ga2v9h5f0ffn3b2l8px63p19fmnwrb-maubot-with-plugins-0.6.0/lib/python3.13/site-packages/maubot/client.py", line 312, in _start
    await self._start_crypto()
  File "/nix/store/49ga2v9h5f0ffn3b2l8px63p19fmnwrb-maubot-with-plugins-0.6.0/lib/python3.13/site-packages/maubot/client.py", line 241, in _start_crypto
    await self.crypto.load()
  File "/nix/store/cyap7csczxwj7iq443xhz0s0li7gxrmn-python3.13-mautrix-0.20.8/lib/python3.13/site-packages/mautrix/crypto/machine.py", line 113, in load
    self.account = await self.crypto_store.get_account()
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cyap7csczxwj7iq443xhz0s0li7gxrmn-python3.13-mautrix-0.20.8/lib/python3.13/site-packages/mautrix/crypto/store/asyncpg/store.py", line 133, in get_account
    self._account = OlmAccount.from_pickle(
                    ~~~~~~~~~~~~~~~~~~~~~~^
        row["account"], passphrase=self.pickle_key, shared=row["shared"]
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/cyap7csczxwj7iq443xhz0s0li7gxrmn-python3.13-mautrix-0.20.8/lib/python3.13/site-packages/mautrix/crypto/account.py", line 58, in from_pickle
    account = cast(OlmAccount, super().from_pickle(pickle, passphrase))
                               ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bn4ha6q0vq5nn14c4r352cjx4jbri2fr-python3.13-python-olm-3.2.16/lib/python3.13/site-packages/olm/account.py", line 163, in from_pickle
    obj._check_error(ret)
    ~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/bn4ha6q0vq5nn14c4r352cjx4jbri2fr-python3.13-python-olm-3.2.16/lib/python3.13/site-packages/olm/account.py", line 96, in _check_error
    raise OlmAccountError(last_error)
olm.account.OlmAccountError: BAD_ACCOUNT_KEY
```

Not sure why. Perhaps something was changed with OLM? Or perhaps something went wrong with my test.


Config:

flake.nix:
```
{
  description = "Maubot NixOS LXC container";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixpkgs-maubot.url = "github:NixOS/nixpkgs?ref=refs/pull/491446/head";
  };

  outputs = { self, nixpkgs, nixpkgs-maubot, ... }: {
    nixosConfigurations.maubot = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit nixpkgs-maubot; };
      modules = [ ./configuration.nix ];
    };
  };
}
```

```
nixpkgs.overlays = [
    (final: prev: {
      maubot = let
        maubot-pkgs = import nixpkgs-maubot {
          system = prev.system;
          config.permittedInsecurePackages = [ "olm-3.2.16" ];
        };
      in maubot-pkgs.maubot;
    })
  ];
```

Might be that it would work on a clean install as I upgraded from 0.5.1 -> 0.6.0 directly.
