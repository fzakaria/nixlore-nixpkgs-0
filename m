From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: net-snmp: broken on darwin since 5.9.5.2
Date: Tue, 27 Jan 2026 01:46:04 +0000
Message-ID: <484253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484253
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The package no longer builds on Darwin.

```
/nix/store/8pk2m0fn7z5dlb86z5qlv1pxa8w68idx-apple-sdk-14.4/Platforms/MacOSX.platform/D
eveloper/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/C
arbonCore.framework/Headers/Resources.h:148:1: note: 'CloseResFile' has been explicitl
y marked deprecated here
  148 | CloseResFile(ResFileRefNum refNum)                            __OSX_AVAILABLE_
BUT_DEPRECATED(__MAC_10_0, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
      | ^
mibgroup/host/data_access/swinst_darwin.c:378:17: error: mixing declarations and code 
is incompatible with standards before C99 [-Werror,-Wdeclaration-after-statement]
  378 |     VersRecHndl versHandle = (VersRecHndl)Get1IndResource('vers', 1);
      |                 ^
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash ../libtool  --mode=com
pile clang -I../include -I. -I../agent -I../agent/mibgroup  -I../snmplib -I/nix/store/
kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include   -g -O2 -DNETSNMP_ENABLE_I
PV6 -fno-strict-aliasing -DNETSNMP_REMOVE_U64 -Werror=declaration-after-statement -g -
O2 -Udarwin25 -Ddarwin25=darwin25  -c -o mibgroup/ip-mib/ipDefaultRouterTable/ipDefaul
tRouterTable_data_get.lo mibgroup/ip-mib/ipDefaultRouterTable/ipDefaultRouterTable_dat
a_get.c
20 warnings and 1 error generated.
2 warnings generated.
make[1]: *** [Makefile:100: mibgroup/host/data_access/swinst_darwin.lo] Error 1
make[1]: *** Waiting for unfinished jobs....
libtool: compile:  clang -I../include -I. -I../agent -I../agent/mibgroup -I../snmplib 
-I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -g -O2 -DNETSN
MP_ENABLE_IPV6 -fno-strict-aliasing -DNETSNMP_REMOVE_U64 -Werror=declaration-after-sta
tement -g -O2 -Udarwin25 -Ddarwin25=darwin25 -c mibgroup/ip-mib/ipDefaultRouterTable/i
pDefaultRouterTable_interface.c  -fno-common -DPIC -o mibgroup/ip-mib/ipDefaultRouterT
able/.libs/ipDefaultRouterTable_interface.o
libtool: compile:  clang -I../include -I. -I../agent -I../agent/mibgroup -I../snmplib 
-I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -g -O2 -DNETSN
MP_ENABLE_IPV6 -fno-strict-aliasing -DNETSNMP_REMOVE_U64 -Werror=declaration-after-sta
tement -g -O2 -Udarwin25 -Ddarwin25=darwin25 -c mibgroup/ip-mib/ipAddressPrefixTable/i
pAddressPrefixTable_data_access.c  -fno-common -DPIC -o mibgroup/ip-mib/ipAddressPrefi
xTable/.libs/ipAddressPrefixTable_data_access.o
libtool: compile:  clang -I../include -I. -I../agent -I../agent/mibgroup -I../snmplib 
-I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -g -O2 -DNETSN
MP_ENABLE_IPV6 -fno-strict-aliasing -DNETSNMP_REMOVE_U64 -Werror=declaration-after-sta
tement -g -O2 -Udarwin25 -Ddarwin25=darwin25 -c mibgroup/ip-mib/ipDefaultRouterTable/i
pDefaultRouterTable_data_access.c  -fno-common -DPIC -o mibgroup/ip-mib/ipDefaultRoute
rTable/.libs/ipDefaultRouterTable_data_access.o
libtool: compile:  clang -I../include -I. -I../agent -I../agent/mibgroup -I../snmplib 
-I/nix/store/kkd3sgaryc9670ynaswljpmay91p8xkr-openssl-3.6.0-dev/include -g -O2 -DNETSN
MP_ENABLE_IPV6 -fno-strict-aliasing -DNETSNMP_REMOVE_U64 -Werror=declaration-after-sta
tement -g -O2 -Udarwin25 -Ddarwin25=darwin25 -c mibgroup/ip-mib/ipDefaultRouterTable/i
pDefaultRouterTable_data_get.c  -fno-common -DPIC -o mibgroup/ip-mib/ipDefaultRouterTa
ble/.libs/ipDefaultRouterTable_data_get.o
make[1]: Leaving directory '/nix/var/nix/builds/nix-57429-872398217/net-snmp-5.9.5.2/a
gent'
make: *** [Makefile:672: subdirs] Error 1


```

It was broken by [7536a8d6d363898e0f511aa81cf2dc000c452b89](https://github.com/net-snmp/net-snmp/commit/7536a8d6d363898e0f511aa81cf2dc000c452b89) that enabled `-Wdeclaration-after-statement` by default.

### Steps to reproduce

Build `net-snmp` from master.

### Expected behaviour

It builds.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.1`
 - nixpkgs: `/nix/store/fky7wjvjv3dwrivwjssk4mxgcvkhlxir-source`
```

### Notify maintainers

@LeSuisse @fabianhjr 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484253
