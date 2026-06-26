From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc,craftos-pc-accelerated: add accelerated variant
Date: Fri, 26 Jun 2026 11:14:03 +0000
Message-ID: <532060.c4809040742@nixpkgs.nixlore.dev>
In-Reply-To: <532060@nixpkgs.nixlore.dev>
References: <532060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532060#issuecomment-4809040742
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm... I'd suggest to have just a single `if`-`else` condition which sets an attribute set with the corresponding values. Something like this:
```nix
lua-ctx = if enableLuaJit then
    {
        luaDir = "craftos2-luajit";
        luaSrc = fetchFromGithub {
            # ...
        };
        # ...
    } else {
        luaDir = "craftos2-lua";
        luaSrc = #...
    };
```
and then you can simply do `lua-ctx.<what you need>` within the rest of the `package.nix` and for future everyone
immediately sees the differences when enabling `enableLuaJit`.

But that's just my 2 cents.
