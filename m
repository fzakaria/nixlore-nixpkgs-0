From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: disable stackoverflow tests on x86_64-darwin
Date: Mon, 15 Sep 2025 20:11:57 +0000
Message-ID: <442969.r3225996162@nixpkgs.nixlore.dev>
In-Reply-To: <442969@nixpkgs.nixlore.dev>
References: <442969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442969#pullrequestreview-3225996162
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

From my basic testing `uname -m` returns `x86_64` under Rosetta, including during nix builds: [Apple recommends](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment#Determine-Whether-Your-App-Is-Running-as-a-Translated-Binary) `sysctl -n sysctl.proc_translated` to check if you're running under Rosetta:

`$(sysctl -n sysctl.proc_translated 2> /dev/null || echo '0')` will return 0 if native and 1 if running under Rosetta

```
[22:18] donn@Donns-Mac-mini:~% uname -m
x86_64
[22:18] donn@Donns-Mac-mini:~% sysctl -n sysctl.proc_translated
sysctl: unknown oid 'sysctl.proc_translated'
[22:18] donn@Donns-Mac-mini:~% exit
Connection to donns-mac-mini.local closed.
[22:18] donn@Donns-Mac-mini-M4:~% nix run nixpkgs#legacyPackages.x86_64-darwin.bash
[22:18] donn@Donns-Mac-mini-M4:~$ uname -m
x86_64
[22:18] donn@Donns-Mac-mini-M4:~$ sysctl -n sysctl.proc_translated
1
[22:18] donn@Donns-Mac-mini-M4:~$ exit
[22:19] donn@Donns-Mac-mini-M4:~% nix run nixpkgs#legacyPackages.aarch64-darwin.bash
[22:19] donn@Donns-Mac-mini-M4:~$ uname -m
arm64
[22:19] donn@Donns-Mac-mini-M4:~$ sysctl -n sysctl.proc_translated
0
```
