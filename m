From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: No way to set challenge type
Date: Mon, 13 Apr 2026 18:03:20 +0000
Message-ID: <509630.c4238555528@nixpkgs.nixlore.dev>
In-Reply-To: <509630@nixpkgs.nixlore.dev>
References: <509630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509630#issuecomment-4238555528
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this can be done with botPolicy, correct me if I'm wrong.
Edit: This is working for me:

```nix
services.anubis = {
  defaultOptions.settings = {
    BIND_NETWORK = "tcp";
    METRICS_BIND_NETWORK = "tcp";
  };

  instances.buildbot = {
    settings = {
      BIND = ":61238";
      METRICS_BIND = ":61239";
      TARGET = "http://127.0.0.1:8010";
    };

    botPolicy.bots = [
      {
        name = "generic-browser";
        user_agent_regex = "Mozilla|Opera";
        action = "CHALLENGE";
        challenge = {
          difficulty = 1;
          algorithm = "metarefresh";
        };
      }
    ];
  };
};
```
