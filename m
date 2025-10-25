From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add core library and system detection
Date: Sat, 25 Oct 2025 19:57:48 +0000
Message-ID: <454237.c3447731879@nixpkgs.nixlore.dev>
In-Reply-To: <454237@nixpkgs.nixlore.dev>
References: <454237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454237#issuecomment-3447731879
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes an eval error if you're using [nixos/nixpkgs/read-only](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs/read-only.nix) and use `config.nixpkgs.hostPlatform.system` somewhere, such as `boot.binfmt.emulatedSystems = lib.remove config.nixpkgs.hostPlatform.system [ … ];`
```
       error: The option `nixpkgs.hostPlatform' is read-only, but it's set multiple times. Definition values:
       - In `<unknown-file>':
           {
             aesSupport = false;
             androidNdkVersion = null;
             androidSdkVersion = null;
             avx2Support = false;
           ...
       - In `/nix/store/yrjd2r5qy9z23pc6xjkc7diy55r6ykcp-source/nixos/modules/hardware/facter/system.nix'
```
