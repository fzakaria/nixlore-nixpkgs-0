From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch-ebpf: fails to build against kernel 6.19.2
Date: Mon, 23 Feb 2026 21:20:26 +0000
Message-ID: <492766.c3947392782@nixpkgs.nixlore.dev>
In-Reply-To: <492766@nixpkgs.nixlore.dev>
References: <492766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492766#issuecomment-3947392782
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested it, and it appears it doesn't take much time at all, about 5 seconds, maybe.

my fix
```nix
{
  boot.kernelPackages = pkgs.linuxPackages_latest.extend (
    _: previous: {
      opensnitch-ebpf = previous.opensnitch-ebpf.overrideAttrs (old: {
        patches = (old.patches or [ ]) ++ [ ./fix-opensnitchd-ebpf-6.19.patch ];
        patchFlags = [ "-p2" ];
        makeFlags = (old.makeFlags or [ ]) ++ [
          "KERNEL_VER=${previous.kernel.version}"
        ];
      });
    }
  );
}
```
Though I haven't tested it yet.
