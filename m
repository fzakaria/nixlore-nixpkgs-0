From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/services/web-apps/websurfx.nix: error converting Lua nil to u8 (expected number or string coercible to number)
Date: Sat, 29 Aug 2026 18:41:00 +0000
Message-ID: <529636.c5464178073@nixpkgs.nixlore.dev>
In-Reply-To: <529636@nixpkgs.nixlore.dev>
References: <529636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529636#issuecomment-5464178073
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a temporary fix for this? It has been pending for two months, and I am eager to try this out

Yes, you could adapt your Nix code with something like below.

```nix
websurfx = {
    enable = true;
    settings = {
      port = 5090;
      http_cache_expiry_time = 60;
      upstream_search_engines = {
        Qwant = false;
        SepiaSearch = false;
      };
    };
  };
```
