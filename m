From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Tue, 26 May 2026 10:07:44 +0000
Message-ID: <453273.c4543200466@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-4543200466
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Letgamer While I do like the new architecture from #364167, installing/enabling FIPS works a bit differently than an external provider like liboqs.

1. `fipsinstall` is already part of openssl- no need for an external package.
2. in addition to modifying providers in openssl.cnf, a `fipsmodule.cnf` needs to be generated (using a non-fips openssl). For example, I have this in my local openssl build:

```nix
    postFixup =
      (orig.postFixup or "")
      + lib.optionalString enableFIPS ''
        OPENSSL_CONF=/dev/null \
          $bin/bin/openssl fipsinstall \
            -out $out/etc/ssl/fipsmodule.cnf \
            -module $out/lib/ossl-modules/fips.so
      '';
```

@thillux I rebased onto staging, and I added `openssl_fips` and `openssl_3_1_2` as top level packages since that's the latest validated version. I also added a warning if `enableFIPS` is true with a non-validated version, and an `installCheckPhase` that ensures the FIPS provider loads and errors on disallowed algorithms like MD5.

For building & testing locally:
```
[ ~/opt/nixpkgs ]  $ nom build '.#openssl_fips'
...

$ nix path-info '.#openssl_fips.out'
/nix/store/qg0448a424db288lkvkvs4vyqf68426q-openssl-3.1.2

$ ls /nix/store/qg0448a424db288lkvkvs4vyqf68426q-openssl-3.1.2/etc/ssl
ct_log_list.cnf  ct_log_list.cnf.dist  fipsmodule.cnf  openssl.cnf  openssl.cnf.dist

$ OPENSSL_CONF=/nix/store/qg0448a424db288lkvkvs4vyqf68426q-openssl-3.1.2/etc/ssl/openssl.cnf ./result-fips-bin/bin/openssl list -providers
Providers:
  base
    name: OpenSSL Base Provider
    version: 3.1.2
    status: active
  fips
    name: OpenSSL FIPS Provider
    version: 3.1.2
    status: active
```
