From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Sat, 08 Nov 2025 13:36:06 +0000
Message-ID: <458193.c3506547861@nixpkgs.nixlore.dev>
In-Reply-To: <458193@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3506547861
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set out to test that the output path (and ~build~ "outcome" caching) is still sensitive to the fetcher implementation details, but at b9464c6a2027, I get
```
$ nix-build -A tests.fetchtorrent.http-link
these 2 derivations will be built:
  /nix/store/n9g0101pg6x025wpnm883462hhl0ipda-fetch-bittorrent-done.sh.drv
  /nix/store/5hgp3mx47xi4h3kd5klkb876ycwskbhw-source-salted-215c55754w4v.drv
these 4 paths will be fetched (0.81 MiB download, 5.02 MiB unpacked):
  /nix/store/51nzl6w8pr7v1q9ks0lyyz2mf1wzsjy5-jsonConfig
  /nix/store/qiaydk0ydv2b1rmpv17nz6rg1sv5zfsb-libnatpmp-20230423
  /nix/store/yhsyv5ndzsr1rpipy01b9wk5981vzznf-miniupnpc-2.3.3
  /nix/store/d483rs8h81s12vb358sv0ygv0flnblcs-transmission-3.00
copying path '/nix/store/51nzl6w8pr7v1q9ks0lyyz2mf1wzsjy5-jsonConfig' from 'https://cache.nixos.org'...
copying path '/nix/store/qiaydk0ydv2b1rmpv17nz6rg1sv5zfsb-libnatpmp-20230423' from 'https://cache.nixos.org'...
copying path '/nix/store/yhsyv5ndzsr1rpipy01b9wk5981vzznf-miniupnpc-2.3.3' from 'https://cache.nixos.org'...
building '/nix/store/n9g0101pg6x025wpnm883462hhl0ipda-fetch-bittorrent-done.sh.drv'...
copying path '/nix/store/d483rs8h81s12vb358sv0ygv0flnblcs-transmission-3.00' from 'https://cache.nixos.org'...
building '/nix/store/5hgp3mx47xi4h3kd5klkb876ycwskbhw-source-salted-215c55754w4v.drv'...
transmission-cli 3.00 (0)
[2025-11-08 12:42:37.912] Transmission 3.00 (0) started
[2025-11-08 12:42:37.912] RPC Server: Adding address to whitelist: 127.0.0.1
[2025-11-08 12:42:37.912] RPC Server: Adding address to whitelist: ::1
[2025-11-08 12:42:37.912] DHT: Generating new id
[2025-11-08 12:42:37.961] web: will verify tracker certs using envvar CURL_CA_BUNDLE: none
[2025-11-08 12:42:37.961] web: NB: this only works if you built against libcurl with openssl or gnutls, NOT nss
[2025-11-08 12:42:37.961] web: NB: invalid certs will show up as 'Could not connect to tracker' like many other errors
[2025-11-08 12:42:38.244] Port Forwarding (NAT-PMP): initnatpmp succeeded (0)
[2025-11-08 12:42:38.244] Port Forwarding (NAT-PMP): sendpublicaddressrequest succeeded (2)
[2025-11-08 12:42:40.268] Port Forwarding: State changed from "Not forwarded" to "Starting"
[2025-11-08 12:43:21.358] DHT: Attempting bootstrap from dht.transmissionbt.com
Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent'
[2025-11-08 12:43:38.985] DHT: Not saving nodes, DHT not ready
[2025-11-08 12:43:38.985] Port Forwarding: Stopped
/nix/store/b9dc84kz2n70qsh04h90vsi8z95hgdcj-source-salted-215c55754w4v
/nix/store/b9dc84kz2n70qsh04h90vsi8z95hgdcj-source-salted-215c55754w4v/downloadedDirectory
error: hash mismatch in fixed-output derivation '/nix/store/5hgp3mx47xi4h3kd5klkb876ycwskbhw-source-salted-215c55754w4v.drv':
         specified: sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=
            got:    sha256-w/3J2neHPWbz1kK2qR0OB64mkwuDI7RJMuoAWz9yyZs=
```
