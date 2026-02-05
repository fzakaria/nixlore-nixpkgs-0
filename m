From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: fix wordlists not available in file picker
Date: Thu, 05 Feb 2026 09:11:28 +0000
Message-ID: <486993.c3852126158@nixpkgs.nixlore.dev>
In-Reply-To: <486993@nixpkgs.nixlore.dev>
References: <486993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486993#issuecomment-3852126158
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do that but in reality you only need it for Wordlists, so I used the two most common wordlist directories and it silently fails if these don't exist on the host

For example I have this in my host config:
```nix
systemd.tmpfiles.rules =
    let
      createLink = src: dest: "L+ ${dest} - - - - ${src}";
    in
    [
      (createLink "${pkgs.wordlists}/share/wordlists" "/usr/share/wordlists")
    ];
```
And this symlink works in the FHS, because /nix is always mounted into the FHS

I implemented a PoC for `wordlistDirs ? []`, but it doesn't look great, we should rather do it with only one wordlistDir, please let me know what is the best way forward here!
