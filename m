From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_latest.opensnitch-ebpf
Date: Sat, 07 Mar 2026 00:02:23 +0000
Message-ID: <490127.c4014869036@nixpkgs.nixlore.dev>
In-Reply-To: <490127@nixpkgs.nixlore.dev>
References: <490127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490127#issuecomment-4014869036
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While waiting for the upstream fix to percolate, I was able to work around it with this config:

```nix
boot.kernelPackages = pkgs.linuxPackages_latest.extend (
  lfinal: lprev: {
    opensnitch-ebpf = lprev.opensnitch-ebpf.overrideAttrs (old:
      # Fixed in 1.8.1: https://github.com/evilsocket/opensnitch/pull/1554
      assert lib.versionOlder old.version "1.8.1";
      {
        preBuild = old.preBuild or "" + ''
          makeFlagsArray+=(EXTRA_FLAGS="-Wno-microsoft-anon-tag -fms-extensions")
        '';
      }
    );
  });
```
