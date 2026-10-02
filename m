From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i2pd: torrent tunnel type
Date: Fri, 02 Oct 2026 18:44:03 +0000
Message-ID: <569458.c5959033477@nixpkgs.nixlore.dev>
In-Reply-To: <569458@nixpkgs.nixlore.dev>
References: <569458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569458#issuecomment-5959033477
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i understand that no release version of i2pd as of now have it, so i am creating this issue kinda "ahead of time"

Thank you for looking into it, actually.

> so the `type` field value that i specified is ignored and got overridden by module

The module was wrongly assuming the type could ever be client or server. This should be fixed on unstable #560212.

As a quick workaround, you could clone `i2pd.nix` from this PR and plug it into your configuration.

```nix
disabledModules = [ "services/networking/i2pd.nix" ];
imports = [ .../i2pd.nix ];
```

>  destination = ""; # mandatory in module, but its not needed for torrent tunnel
>  port = rpcport; # mandatory in module, but its not needed for torrent tunnel

Since the torrent tunnel wouldn't probably fit into client/server classification, I guess we will have to merge them into a single option down the line as was proposed in [#225601](https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3939164227).
