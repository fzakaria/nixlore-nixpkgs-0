From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ankiAddons.fsrs4anki-helper
Date: Mon, 23 Mar 2026 17:45:09 +0000
Message-ID: <502337.c4112544774@nixpkgs.nixlore.dev>
In-Reply-To: <502337@nixpkgs.nixlore.dev>
References: <502337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502337#issuecomment-4112544774
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that it works on the [latest master](https://github.com/NixOS/nixpkgs/commit/719acd5ae9c29ac269b7573ba197be0287aa282b):
```nix
# anki.nix
{
  pkgs ? import ./. { },
}:
pkgs.anki.withAddons [
  (pkgs.ankiAddons.fsrs4anki-helper.withConfig {
    config = {
      auto_reschedule_after_sync = true;
      auto_disperse_after_sync = true;
      auto_disperse_after_reschedule = true;
      display_memory_state = true;
    };
  })
]
```
```shellSession
nix-build anki.nix && env QT_STYLE_OVERRIDE="fusion" ./result/bin/anki -b /tmp/anki-test
```
https://github.com/user-attachments/assets/a89f0a50-24a1-4e96-8134-fe8e7d77fff4

As mentioned in the previous comment, this looks like an issue with the home-manager module, so I'm gonna close this issue.
