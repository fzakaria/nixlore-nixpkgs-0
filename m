From: "grappas" <grappas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zabbix74.server: cannot build
Date: Wed, 16 Jul 2025 08:44:20 +0000
Message-ID: <425720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425720
X-GitHub-Login: grappas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

The `zabbix74.server` package fails to build on `nixos-unstable` due to a missing `libpcre2` dependency when running `./configure`. The build fails with:
```
configure: error: cannot find pkg-config package for libpcre2
```
This likely means that the build inputs are missing a dev version of `libpcre2`, i.e. `pcre2.dev`.


### Steps to reproduce

My flake.nix:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mdatp = {
      url = "github:NitorCreations/nix-mdatp";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, mdatp, ... }:
    let
      hostname = builtins.readFile ./hostname.txt;
      cleanHostname = nixpkgs.lib.strings.removeSuffix "\n" hostname;
    in {
      nixosConfigurations.${cleanHostname} = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [

          # przekazujemy home-manager jako argument do configuration.nix
          home-manager.nixosModules.home-manager
          ./configuration.nix
          mdatp.nixosModules.mdatp

          {
            # ustawiamy hostname systemu
            networking.hostName = cleanHostname;
            services.mdatp.enable = true;

          services.zabbixServer = {
            enable = true;
            package = nixpkgs.legacyPackages.x86_64-linux.zabbix74.server;
          };

          services.zabbixWeb = {
            enable = true;
            hostname = "my.super.hostname";
            package = nixpkgs.legacyPackages.x86_64-linux.zabbix74.web;
          };

          services.zabbixAgent = {
            enable = true;
            server = "localhost";
          };

          }
        ];
      };
    };
}
```

### Expected behaviour

Just build.

### Screenshots

_No response_

### Relevant log output

```console
last 25 log lines:
       > checking for strong AES privacy protocol support... no
       > checking for localname in struct snmp_session... yes
       > checking for DES privacy protocol support... yes
       > checking for SSH2 support... yes
       > checking for defined LIBSSH2_METHOD_KEX... yes
       > checking for defined LIBSSH2_METHOD_HOSTKEY... yes
       > checking for defined LIBSSH2_METHOD_CRYPT_CS... yes
       > checking for defined LIBSSH2_METHOD_CRYPT_SC... yes
       > checking for defined LIBSSH2_METHOD_MAC_CS... yes
       > checking for defined LIBSSH2_METHOD_MAC_SC... yes
       > checking for zlib support... yes
       > checking for pthread.h... (cached) yes
       > checking for process shared libpthread support... yes
       > checking for libevent support... yes
       > checking for OpenSSL support... yes
       > checking if OpenSSL supports PSK... yes
       > checking for LDAP support of ldap.h... yes
       > checking for gawk... (cached) gawk
       > checking for curl-config... /nix/store/0xbikmlg7655qqjgavghrqzmc42s96q8-curl-8.14.1-dev/bin/curl-config
       > checking for the version of libcurl... 8.14.1
       > checking for libcurl >= version 7.19.1... yes
       > checking for main in -lcurl... yes
       > checking whether libcurl is usable... yes
       > checking pkg-config is at least version 0.9.0... yes
       > configure: error: cannot find pkg-config package for libpcre2
       For full logs, run:
         nix log /nix/store/5gzh287cx6fsk4gcas1fpynmhkh4krif-zabbix-server-7.4.0.drv
error: 1 dependencies of derivation '/nix/store/l815hfd2gr6c35012aphcnj30p3bg3zy-unit-zabbix-server.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s6ygi508vc0gjaid5zs8fh7y1n4xrkzl-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2y942pmi70j0zzm5r58ypgdfgav6dxz3-etc.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`

 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425720
