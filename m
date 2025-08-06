From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: caddy.withPlugins + protomaps/go-pmtiles/caddy
Date: Wed, 06 Aug 2025 08:55:57 +0000
Message-ID: <430090.c3158390044@nixpkgs.nixlore.dev>
In-Reply-To: <430090@nixpkgs.nixlore.dev>
References: <430090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430090#issuecomment-3158390044
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of this is https://github.com/protomaps/go-pmtiles don't have `go.{mod,sum}` under the [caddy module directory](https://github.com/protomaps/go-pmtiles/tree/main/caddy)

I tried [some other caddy module](https://github.com/darkweak/storages/tree/main/badger/caddy) and the install check phase was able to pass:
```nix
caddy.withPlugins {
  hash = "sha256-g8TfkhhtKLxFKuJqLjyBclA1vMaT9pnz+/Wjs+5ceEg=";
  plugins = [
    "github.com/WeidiDeng/caddy-cloudflare-ip@v0.0.0-20231130002422-f53b62aa13cb"
    "github.com/caddy-dns/cloudflare@v0.2.2-0.20250724223520-f589a18c0f5d"
    "github.com/caddyserver/cache-handler@v0.16.0"
    "github.com/darkweak/storages/badger/caddy@v0.0.15" # <- this one
  ];
}
```
```console
$ ./result/bin/caddy build-info | grep badger
dep     github.com/darkweak/storages/badger     v0.0.15
dep     github.com/darkweak/storages/badger/caddy       v0.0.15
dep     github.com/dgraph-io/badger/v3  v3.2103.5
build   -tags=nobadger,nomysql,nopgx
```
