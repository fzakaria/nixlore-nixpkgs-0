From: "drnfc" <drnfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapraid: Cannot find smartctl
Date: Wed, 02 Sep 2026 03:35:04 +0000
Message-ID: <556499.c5503930127@nixpkgs.nixlore.dev>
In-Reply-To: <556499@nixpkgs.nixlore.dev>
References: <556499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556499#issuecomment-5503930127
X-GitHub-Login: drnfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the overide that I'm using to get around it.  idk if it helps.  Full disclosure, its AI generated:
```
      packages.snapraid = pkgs.snapraid.overrideAttrs (oldAttrs: {
        postPatch = (oldAttrs.postPatch or "") + ''
          substituteInPlace cmdline/unix.c \
            --replace-fail '"/usr/sbin/smartctl"' '"${pkgs.smartmontools}/bin/smartctl"'
        '';
        postInstall = "";
      });
```
