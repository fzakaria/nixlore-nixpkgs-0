From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/anubis: TCP BINDs broken
Date: Sat, 21 Mar 2026 10:37:39 +0000
Message-ID: <482485.c4103041904@nixpkgs.nixlore.dev>
In-Reply-To: <482485@nixpkgs.nixlore.dev>
References: <482485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482485#issuecomment-4103041904
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a bug imo, really annoying in your case but unfortunately a necessary change.
> - https://github.com/NixOS/nixpkgs/issues/464783#issuecomment-3574989739

@Labdabeta your problem isn't related to the configuration of `BIND` as a TCP socket.  
For the support of multiple instances we had to force users to explicitly set `BIND` and `METRICS_BIND` to a correct runtime directory when using unix sockets.  
We decided to not change the defaults at the same time.  
This was explained multiple times such as in https://github.com/NixOS/nixpkgs/issues/464783.

In your case you properly configured `BIND` but not `METRICS_BIND`.  
Note that `BIND_NETWORK=tcp` does not set `METRICS_BIND_NETWORK`. You have to set it manually as well even if you don't use it.  

Please update your configuration to:

```nix
services.anubis.instances.example = {
  enable = true;
  settings = {
    BIND_NETWORK = "tcp";
    BIND = ":18080";
    METRICS_BIND = "/run/anubis/anubis-example/anubis-metrics.sock";
    TARGET = "http://localhost:8080/";
  };
};
```

This should be fixed in the next release: https://github.com/NixOS/nixpkgs/pull/457055.  
Unfortunately I don't think this would be an acceptable backport: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases.

> sorry, have been busy, @corps-fini, you implemented the assert/checks

The assert prevents users to end up with an invalid configuration, it must be kept.
