From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Thu, 14 May 2026 10:18:49 +0000
Message-ID: <491672.c4449777837@nixpkgs.nixlore.dev>
In-Reply-To: <491672@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#issuecomment-4449777837
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas I was trying to update to openproject 17.4.0 so I checkout the git v17.4.0 release and run
```
bundle install
bundix
```
and copied Gemfile, Gemfile.nix, gemset.nix and Gemfile.modules to the package directory.

Now I get this error trying to build:
``` 
error: hash mismatch in fixed-output derivation '/nix/store/l6lprfg2zj4hgqvddxa2wqp6mmy4y739-commonmarker-2.8.1.gem.drv':
        likely URL: (unknown)
         specified: sha256-+FVZnMaFX0E31y3KyulXFFEHWv5ubIUi66NT35uB0L8=
            got:    sha256-94yvPPxnH8ZOhcn0nqqw+07TqW5Uib5sx/WQZXaM9j4=
error: 1 dependencies of derivation '/nix/store/474b3ajc9vk27hq2ff4rcawnzad7q6vy-commonmarker-2.8.1-src.drv' failed to build
error: 1 dependencies of derivation '/nix/store/miq568vrlll2hbb11s521dla60h0qbqd-cargo-deps-vendor-staging.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wwc6hp8cd1s1z8jaai7mg5fzk33hzl8j-cargo-deps-vendor.drv' failed to build
error: 2 dependencies of derivation '/nix/store/df9fsm1yvqbkwzd5l8nxdwq36rq9jvqn-ruby4.0-commonmarker-2.8.1.drv' failed to build
ffi> 100 873.5k 100 873.5k   0      0 433.1k      0   00:02   00:02         428.8k
error: hash mismatch in fixed-output derivation '/nix/store/n37vkzi0li14kd9ldajq4dhscdx1j7yc-ffi-1.17.4.gem.drv':
        likely URL: (unknown)
         specified: sha256-sgjwb5H/2PXhGT2jyuPSzPwn/Db7pXe69pjSbZHAgN8=
            got:    sha256-vNFkLgbw0W/J4JrG1Jw6cpi5eJvLWBJzAvk05DfWCs8=
error: 1 dependencies of derivation '/nix/store/hwd81gz3lpdrvmhivlysn8fxmcwf3a1n-ruby4.0-ffi-1.17.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3h6h5ad6c92awyv6jxv5hicrjwqy9gni-ruby4.0-rb-inotify-0.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n00lp1rvw8f8s4jd9xndsaza8gi8yjrc-ruby4.0-sys-filesystem-1.5.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1iyambzhjwdqylwn1j0g9djmmx63xnvz-ruby4.0-ruby-vips-2.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9hdg2ph81ikaq4wln9rb440ckysdrb4f-ruby4.0-image_processing-1.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0ppznbrd9gvyns1wrf356dq3ak4lx5c-ruby4.0-carrierwave-2.2.6.drv' failed to build
nokogiri> 100  4.16M 100  4.16M   0      0 936.9k      0   00:04   00:04         934.7k
error: hash mismatch in fixed-output derivation '/nix/store/7wn4ad6hb61a4gv1hzdmgh8a9ckh4ghc-nokogiri-1.19.2.gem.drv':
        likely URL: (unknown)
         specified: sha256-w01cgggCVYdVRgjpj9iKsSWynID5NSuCGWTppdXPvRk=
            got:    sha256-OP3YtZ2z1eqeffsUcC6IK5v4GRmNW/l28X684SxIF1Y=
```
Manually updating these hases in the gemset.nix doesnt seem to solve the issue :(
