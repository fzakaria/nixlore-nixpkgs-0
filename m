From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ghostunnel: Documentation rendering bug
Date: Tue, 11 Nov 2025 15:12:43 +0000
Message-ID: <432550.c3517376399@nixpkgs.nixlore.dev>
In-Reply-To: <432550@nixpkgs.nixlore.dev>
References: <432550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432550#issuecomment-3517376399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand correctly that this only affects how the manual looks, but does not cause any other issues?

It breaks assumption how the options are structured. Before there where only options like `abc.def.enable`. Now we have potentially duplicated options that do not really fit the scheme of the existing options.

> The `<imports ...>` syntax is meant to convey that the option is available only when imported.

We should borrow the syntax from https://nixos.org/manual/nixos/unstable/#modular-services as anything else is a little confusing as if the namespace is being shared which it isn't.

So
```
system.services.<name>.imports = [ pkgs.ghostunnel.services.default ];
```
or
```
system.services.<name>.ghostunnel.package = <package>;
```
would fit better in my opinion.

Also I am wondering why the default behind services is required. We could just default to that
