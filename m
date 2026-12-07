From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-screenshot: remove
Date: Mon, 07 Dec 2026 09:17:41 +0000
Message-ID: <473840.c7477392383@nixpkgs.nixlore.dev>
In-Reply-To: <473840@nixpkgs.nixlore.dev>
References: <473840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473840#issuecomment-7477392383
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a clear path in which we can make gnome use cinnamon 6.8's screenshot tool without performing too much opinionated changes in the source code of the Gnome we ship. Hence I revert this PR to simply remove `gnome-screenshot`, and I advice @mkg20001 or anyone else that wishes to keep using it, to add it in an overlay, in addition to this overlay which will probably also be needed:

```nix
      gnome-shell = super.gnome-shell.overrideAttrs (oldAttrs: {
        patches = (oldAttrs.patches or [ ]) ++ [
          # Revert:
          #
          # https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/3760
          #
          # And fix:
          #
          # https://gitlab.gnome.org/GNOME/gnome-screenshot/-/issues/262
          #
          # Based upon:
          #
          # https://www.omgubuntu.co.uk/2025/10/gnome-screenshot-app-no-longer-works-in-gnome-49
          (super.fetchpatch {
            url = "https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/3760.patch";
            hash = "sha256-94OuZ5ioN7h4uu/RS9/THIXB+jDuL1J7OC2OAaKh3F0=";
            revert = true;
          })
        ];
      });
```
