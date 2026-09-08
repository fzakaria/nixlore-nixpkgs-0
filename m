From: "tcmal" <tcmal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: emacsclient.desktop is broken when run with no file (ie from launcher)
Date: Tue, 08 Sep 2026 22:09:14 +0000
Message-ID: <561300.c5592537653@nixpkgs.nixlore.dev>
In-Reply-To: <561300@nixpkgs.nixlore.dev>
References: <561300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561300#issuecomment-5592537653
X-GitHub-Login: tcmal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set `services.emacs.enable` and add it to `environment.systemPackages`

I have an intermediate step that removes some `.desktop` files, but it doesn't modify them: https://tangled.org/aria.rip/infra/blob/aria%2Fjj%2Fvxokskuskryq/nix/modules/services/emacs/overlay.nix#L82

```nix
      emacsWithoutDesktop = final.runCommand "emacs-nodesktop" { } ''
        cp -rLs --no-preserve=mode ${emacsWithPackages}/ $out/;
        rm -f $out/share/applications/emacs.desktop;
        rm -f $out/share/applications/emacs-mail.desktop;
        rm -f $out/share/applications/emacsclient-mail.desktop;
      '';
```
