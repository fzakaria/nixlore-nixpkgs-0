From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-screenshot: remove
Date: Thu, 25 Dec 2025 10:00:03 +0000
Message-ID: <473840.c3691252692@nixpkgs.nixlore.dev>
In-Reply-To: <473840@nixpkgs.nixlore.dev>
References: <473840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473840#issuecomment-3691252692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I guess you are right as for keeping the package. However, I think the Cinnamon folks should take ownership of this project, since it _is_ problematic IMO that we distribute a program declared as obsolete.

Slightly related, is the fact that `gnome-screenshot` doesn't work on GNOME 49, but it can work if the following overlay is used:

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

So I wonder if we should apply that patch in Nixpkgs too..
