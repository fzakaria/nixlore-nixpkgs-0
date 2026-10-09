From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fennel discussion: Should Fennel be packaged individually or as a Lua Package?
Date: Fri, 09 Oct 2026 19:20:29 +0000
Message-ID: <506834.c6087682659@nixpkgs.nixlore.dev>
In-Reply-To: <506834@nixpkgs.nixlore.dev>
References: <506834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506834#issuecomment-6087682659
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> while LuaRocks wraps the actual lua script in a wrapper, leading to the weird workaround seen in deps-fnl

This could have been fixed by the fennel maintainers if they had added the following to their rockspecs:

```lua
deploy = {
  wrap_bin_script = false
}
```

But [they've decided to stop publishing to luarocks](https://github.com/bakpakin/Fennel/commit/023dba6e09e9bde49d9065e7816f8bd1b376f537#diff-76ed074a9305c04054cdebb9e9aad2d818052b07091de1f20cad0bbac34ffb52) so packaging it as an individual module is definitely the way to go.
