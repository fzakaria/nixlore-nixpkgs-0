From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rbw: 1.13.2 -> 1.14.0"
Date: Fri, 29 Aug 2025 10:48:46 +0000
Message-ID: <438197.c3236608432@nixpkgs.nixlore.dev>
In-Reply-To: <438197@nixpkgs.nixlore.dev>
References: <438197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438197#issuecomment-3236608432
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overlay for this is

```nix
final: prev: {
  rbw = prev.rbw.overrideAttrs (
    let
      version = "1.13.2";
      src = final.fetchzip {
        url = "https://git.tozt.net/rbw/snapshot/rbw-${version}.tar.gz";
        hash = "sha256-ebLbdIF+BybK7ssNtZacGWmAEwdNZh8b94QYgvcwzmM=";
      };
    in
    {
      inherit version src;
      cargoDeps = final.rustPlatform.fetchCargoVendor {
        inherit src;
        hash = "sha256-xDb4shDHCbd0yuTSAt80i1aqyuhpkfd/fYF98CfXdcM=";
      };
    }
  );
}
```

After a rebuild, I had to restart `rbw-agent` (`pkill -f rwb-agent`) and it started to work
