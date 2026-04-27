From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 12:27:10 +0000
Message-ID: <513348.c4326946203@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4326946203
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying `home-configuration.nix` from a nix builder and processing it on darwin with groff 1.24.1 I can see the manpage taking a comparatively long time. Thanks for the providing helpful context, @thiagokokada.

Disabling the warnings via `-W all` does not seem to have a significant impact on improving the performance on my test system.

My instructions regarding the `-V` flag were ambiguous, apologies for that. Could you please included it when processing a man page:

```
time zcat /run/current-system/sw/share/man/man5/configuration.nix.5.gz | groff -V -Tascii -man >/dev/null
```

I'll have a closer look at the commands in the pipeline that groff runs, maybe this helps to identify the culprit.
