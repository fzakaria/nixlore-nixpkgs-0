From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iocaine: incorrect sandboxing logic
Date: Tue, 29 Sep 2026 21:14:29 +0000
Message-ID: <568370.c5899033329@nixpkgs.nixlore.dev>
In-Reply-To: <568370@nixpkgs.nixlore.dev>
References: <568370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568370#issuecomment-5899033329
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/be41c039f3b206f0fdd7cdb8edc23a81b2f1f93b/nixos/modules/services/networking/iocaine.nix#L37-L39
> 
> As a result, if an IP address is specified for `server.*.bind` instead of the Unix domain socket, the systemd service does not allow `AF_INET` and `AF_INET6`, so a previously working (on Nixocaine) configuration of binding to `127.0.0.1:12345` ends up crashing, as Iocaine can not do a network bind.

are you sure that's related to this? the check only restricts those on a path (`hasPrefix "/"`) and I've been running this kind of configuration on my system for months now with no issues: https://git.poz.pet/poz/niksos/src/commit/755de63d/hosts/szparag/services/forgejo.nix#L113-L117 (`host = 127.0.0.1; iocainePort = 4923;`)

> ### Expected behaviour
> 
> Binding to IP addresses should be possible (or warned against with documentation on how to set up Unix domain sockets, idk, but still possible).

I'm not a networking expert but as I understand from the module and your issue, unix sockets are the preferred method when binding on the same machine as the service it's running on - aren't there still use cases where binding to an IP address would be better? I don't know if warning if any addresses are present would be a good thing

> The example provided by `services.iocaine.settings` documentation doesn't work, either:
> 
> https://github.com/NixOS/nixpkgs/blob/72c8803068bf8e85ceeaa03c1b5793b0b3cd1f57/nixos/modules/services/networking/iocaine.nix#L84-L105
> 
> It binds to `localhost:2137`, but this configuration actually fails deserialization, because Iocaine [uses `tokio_listener::ListenerAddress` in configuration](https://git.madhouse-project.org/iocaine/iocaine/src/commit/81478c9a762b0272de74d39f8764f8e912e68fc0/iocaine/src/dominatrix/mod.rs#L66), which [doesn't support `localhost` value](https://docs.rs/tokio-listener/0.5.2/tokio_listener/enum.ListenerAddress.html). This is not directly related to sandboxing settings (which would prevent the example from working anyway, of course), and is arguably a bug in tokio-listener crate that Iocaine runs into.

I'll fix this, thank you!!
