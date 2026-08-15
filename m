From: "fifty-six" <fifty-six@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam.services: fprintd fingerprint authentication fails after suspend/resume due to stale PAM sessions in screen locker
Date: Sat, 15 Aug 2026 08:18:16 +0000
Message-ID: <432276.c5301337446@nixpkgs.nixlore.dev>
In-Reply-To: <432276@nixpkgs.nixlore.dev>
References: <432276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432276#issuecomment-5301337446
X-GitHub-Login: fifty-six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up setting under security.pam.services
```nix
    // lib.genAttrs [ "sudo" "run0" "login" "swaylock" "polkit-1" ] (service: {
      rules.auth.unix.order = 10;
      rules.auth.fprintd.order = 20;
    });
```
This gives you a password prompt first - and if you put in an empty pw you get the fingerprint reader popup. It's slightly more effort but I prefer it anyways because it gives you the opportunity to type in your pw without forcibly failing the fprint reader.

But, more importantly for this issue, this also solves the issue with wake from suspend for me - I just hit <Enter> on swaylock/gtklock/whatever and then use my fingerprint and it works instantly, whereas previously I was having to wait like 5s+ for the fingerprint reader to start working again.

EDIT: nvm this doesn't seem to consistently fix it, though it works more reliably than before I think.
