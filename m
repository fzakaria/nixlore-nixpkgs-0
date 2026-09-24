From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _1password-gui: 8.12.34 -> 8.12.36
Date: Thu, 24 Sep 2026 07:18:55 +0000
Message-ID: <566193.r5301081833@nixpkgs.nixlore.dev>
In-Reply-To: <566193@nixpkgs.nixlore.dev>
References: <566193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566193#pullrequestreview-5301081833
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @khaneliman, a few follows ups to this PR.

1. I believe the title of the PR and the commit (where you update the GUI) needs to be changed with the `_1password-gui` (unless I have misunderstood the contributing guide). Given you only changed the update script but bumped the GUI.
2. Also, as per the build by @pbsds, it looks as though 1password renamed the desktop file which caused the error message `install: cannot stat 'resources/1password.desktop': No such file or directory`

You can confirm by getting the latest after-install.sh file:

```
curl -Ls https://downloads.1password.com/linux/tar/stable/x86_64/1password-8.12.36.x64.tar.gz | tar xzO 1password-8.12.36.x64/after-install.sh > after-install.sh
```

Then on line 178 you can see they noted it in their comments:

```bash
    if [ -d /usr/share/applications ]; then
      # Remove the entry from installs that predate the fully-qualified desktop
      # name (required by the GNOME 50+ GlobalShortcuts portal) so upgrades
      # don't leave a duplicate menu entry behind. The install below refreshes
      # the menu cache after this removal.
      rm -f /usr/share/applications/1password.desktop
      # xdg-desktop-menu will only be available if xdg-utils is installed, which is likely but not guaranteed
      if [ -n "$(which xdg-desktop-menu)" ]; then
        xdg-desktop-menu install --mode system --novendor ./resources/com.onepassword.OnePassword.desktop
      else
        install -m0644 ./resources/com.onepassword.OnePassword.desktop /usr/share/applications
      fi
    fi
```

Therefore we must update the file `pkgs/by-name/_1/_1password-gui/linux.nix`

On line 112 to 114: 
```
      install -Dt $out/share/applications resources/com.onepassword.OnePassword.desktop
      substituteInPlace $out/share/applications/com.onepassword.OnePassword.desktop \
        --replace-fail 'Exec=/opt/1Password/1password' 'Exec=1password'
```

Disclosure: I used an LLM for assistance in tracking down the issue and manually confirmed each part manually. This review was handwritten by me.
