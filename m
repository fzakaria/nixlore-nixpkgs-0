From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_latest.opensnitch-ebpf
Date: Mon, 16 Mar 2026 22:09:03 +0000
Message-ID: <490127.c4070943900@nixpkgs.nixlore.dev>
In-Reply-To: <490127@nixpkgs.nixlore.dev>
References: <490127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490127#issuecomment-4070943900
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While waiting for the upstream fix to percolate, I was able to work around it with this config:
> 
> boot.kernelPackages = pkgs.linuxPackages_latest.extend (
>   lfinal: lprev: {
>     opensnitch-ebpf = lprev.opensnitch-ebpf.overrideAttrs (old:
>       # Fixed in 1.7.3: https://github.com/evilsocket/opensnitch/pull/1554
>       assert lib.versionOlder old.version "1.7.3";
>       {
>         preBuild = old.preBuild or "" + ''
>           makeFlagsArray+=(EXTRA_FLAGS="-Wno-microsoft-anon-tag -fms-extensions")
>         '';
>       }
>     );
>   });

Confirmed this fixes it for me.
