From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Crashes upon launch when using harper x86_64 linux
Date: Thu, 09 Jul 2026 09:53:36 +0000
Message-ID: <539153.c4923807687@nixpkgs.nixlore.dev>
In-Reply-To: <539153@nixpkgs.nixlore.dev>
References: <539153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539153#issuecomment-4923807687
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

then it'd probably best to warn upstream that their plugin might break once obsidian updates their bundled electron, which they probably will do with the next release.
i'm not sure whether issues caused by third-party plugins should be considered issues of obsidian in nixpkgs, so i don't think there needs to be a patch for it here. i always test obsidian using a pretty much empty vault.

the following can be used to override obsidian's electron, for those who need it:
```nix
pkgs.obsidian.override { electron = pkgs.electron_40; } # note that electron_40 will soon be insecure due to eol
```

this issue can be closed as not planned imo, since i don't see any need for the maintainers to do something about it. or am i missing something?

@r3quisitevariety i'd appreciate it if you could update the title to include that harper is needed for the issue to appear, something like `obsidian: crash on launch when using harper` or similar, to make it easier for people glossing over the list of issues to see whether this one is relevant for them
