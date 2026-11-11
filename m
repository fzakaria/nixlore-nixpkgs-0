From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] injectd: init at 1.0.0
Date: Wed, 11 Nov 2026 15:52:59 +0000
Message-ID: <586414.r5861504088@nixpkgs.nixlore.dev>
In-Reply-To: <586414@nixpkgs.nixlore.dev>
References: <586414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586414#pullrequestreview-5861504088
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on x86.

A few notes though:

You could use `fetchFromCodeberg` in place of `fetchFromGitea` to avoid
specifying the `domain` field manually.

More importantly, this:

```nix
  postPatch = ''
    substituteInPlace main.cpp \
      --replace-fail "/usr/share/injectd/" "$out/share/injectd/"
  '';
```

won't work how you'd expect at run time, as `$out/share/injectd/` refers to a
directory in the read-only nix store. Meaning users won't be able to edit these
files, contrary to what you seem to intend to be possible, judging by the
'Customization' section in your project's README.  And using `/usr/share` for
this, even on FHS-compliant systems, is quite unusual. Perhaps `~/.config` or
`~/.local/share` could be a better fit for the text files?

Your `install` and `uninstall` sub commands also won't work on NixOS.

In the `enable` command you explicitly account for NixOS, which is nice, but in
the `disable` command you don't and just imperatively disable the service,
which will not persist across system activations and reboots.

Additionally, I think you could make it clearer under what license the project
is. I grepped over your codebase and only found references to the license in
the Arch-specific package files as well as in `derivation.nix`. A simple
`COPYING` file and/or header in your source files could help a lot.

Either way, with just 9 commits and the project being out for under 2 months, I
think it's quite early for inclusion in nixpkgs.
