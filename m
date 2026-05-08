From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 18:24:46 +0000
Message-ID: <508784.c4408873597@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4408873597
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'd rather just use the hash for the valid `.tar.gz`.

But I can reproduce the GHA hash with this expression:
```
nix-build -E "with import <nixpkgs> {}; fetchurl {url = \"https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz\"; sha256 = lib.fakeSha256; }"
this derivation will be built:
  /nix/store/xrprha6hrcygczc7v6rwg0fra53z0xsl-agent.tar.gz.drv
these 16 paths will be fetched (5.1 MiB download, 19.5 MiB unpacked):
  /nix/store/vk8cv7mc3fz6szqlbdggbfqy1khyhdl7-curl-8.19.0
  /nix/store/klqjq04ms1g8skvj7xjlcwji906cyrkm-curl-8.19.0-bin
  /nix/store/bs6pcmlpyv5q6304mjn137myab9qcfp3-curl-8.19.0-dev
  /nix/store/xkv34sn9p3ahkxfbh4rmbdk6h15l6xpp-curl-8.19.0-man
  /nix/store/4zj0cy2gvhskszyvzjhqmiygirm4n68l-krb5-1.22.1
  /nix/store/2rwa97ifi9agfx3lx2cda446gfnj93bm-krb5-1.22.1-dev
  /nix/store/79k3m4jypslglx3gl4riqmr7nglv9cfx-krb5-1.22.1-lib
  /nix/store/w5h22rxig70nv759830xr25854fl35nk-libssh2-1.11.1
  /nix/store/dq7sxbi2ps4nprf5ngqwpv85adhj4bsj-libssh2-1.11.1-dev
  /nix/store/pdrv3g6m904x35m8n5qglf8hfry5csy6-mirrors-list
  /nix/store/cfnra735sh6n0v2z7ibzz8h9v0xlx9kn-nghttp2-1.68.1
  /nix/store/1sc8mkcjb9c3m8cbq0d8fljxsm49vfq3-nghttp2-1.68.1-dev
  /nix/store/53kw7fmjflwpjbjd52jg1d4gdjldifnd-nghttp2-1.68.1-lib
  /nix/store/jn166h76cwg4aqq04dq5g0z88zm1znyx-openssl-3.6.1
  /nix/store/v0nbb6d2amhxgvrvhd50klwa3szwb1zf-openssl-3.6.1-bin
  /nix/store/q08a5gi8hk241j6i1qka64qcmjl93sdn-openssl-3.6.1-dev
copying path '/nix/store/pdrv3g6m904x35m8n5qglf8hfry5csy6-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/xkv34sn9p3ahkxfbh4rmbdk6h15l6xpp-curl-8.19.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/cfnra735sh6n0v2z7ibzz8h9v0xlx9kn-nghttp2-1.68.1' from 'https://cache.nixos.org'...
copying path '/nix/store/53kw7fmjflwpjbjd52jg1d4gdjldifnd-nghttp2-1.68.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jn166h76cwg4aqq04dq5g0z88zm1znyx-openssl-3.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1sc8mkcjb9c3m8cbq0d8fljxsm49vfq3-nghttp2-1.68.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/79k3m4jypslglx3gl4riqmr7nglv9cfx-krb5-1.22.1-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/w5h22rxig70nv759830xr25854fl35nk-libssh2-1.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v0nbb6d2amhxgvrvhd50klwa3szwb1zf-openssl-3.6.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/4zj0cy2gvhskszyvzjhqmiygirm4n68l-krb5-1.22.1' from 'https://cache.nixos.org'...
copying path '/nix/store/vk8cv7mc3fz6szqlbdggbfqy1khyhdl7-curl-8.19.0' from 'https://cache.nixos.org'...
copying path '/nix/store/q08a5gi8hk241j6i1qka64qcmjl93sdn-openssl-3.6.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2rwa97ifi9agfx3lx2cda446gfnj93bm-krb5-1.22.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/klqjq04ms1g8skvj7xjlcwji906cyrkm-curl-8.19.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/dq7sxbi2ps4nprf5ngqwpv85adhj4bsj-libssh2-1.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bs6pcmlpyv5q6304mjn137myab9qcfp3-curl-8.19.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/xrprha6hrcygczc7v6rwg0fra53z0xsl-agent.tar.gz.drv'...
structuredAttrs is enabled

trying https://web.archive.org/web/20251210212517id_/https://app.netdata.cloud/agent.tar.gz
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100 15.77M   0 15.77M   0      0  2.74M      0           00:05          2.66M
error: hash mismatch in fixed-output derivation '/nix/store/xrprha6hrcygczc7v6rwg0fra53z0xsl-agent.tar.gz.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-C5IX4ffKtCDZ8kp7w3AtesGykISaRqzGDMBHjIY6Ie4=
```
That hash leads to a `.tar.gz.gz` download. I just updated the `nixpkgs` channel. Is it related to the different `curl` version? The `nixpkgs-review` was able to build the package previously.
