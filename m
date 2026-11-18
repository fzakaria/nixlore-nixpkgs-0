From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.lua-resty-http: add lua-resty-string to fix runtime
Date: Wed, 18 Nov 2026 14:15:36 +0000
Message-ID: <589353.c6981152106@nixpkgs.nixlore.dev>
In-Reply-To: <589353@nixpkgs.nixlore.dev>
References: <589353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589353#issuecomment-6981152106
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked this again now and apparently I did something wrong yesterday. I use this in nginx with
```
  luaEnv = pkgs.luajit_openresty.withPackages (
    ps:
      [ ps.lua-resty-core ps.lua-cs-bouncer ]
  );
```

and with the edit in `generated.nix` it leads to a lua env like

```
[leona@hydra01:~]$ ls /nix/store/4m5s4vd0s066bz8icp42np75a6fi6ccr-luajit-2.1-20260824-env/lib/lua/5.1/resty/
aes.lua  core  core.lua  lrucache  lrucache.lua  md5.lua  random.lua  sha1.lua  sha224.lua  sha256.lua  sha384.lua  sha512.lua  sha.lua  string.lua

[leona@hydra01:~]$ ls /nix/store/4m5s4vd0s066bz8icp42np75a6fi6ccr-luajit-2.1-20260824-env/lib/lua/5.1/
cjson.so  crowdsec  ngx  resty
```

With the change in `overrides.nix`, this no longer happens and `string.lua` is missing

```
[leona@hydra01:~]$ ls /nix/store/sigyyysrvaax8x55wvhh7n678cck4fwl-luajit-2.1-20260824-env/lib/lua/5.1/resty/
core  core.lua  lrucache  lrucache.lua
```

I'm not quite sure why this happens, however in the current state this PR does not satisfy my goal
