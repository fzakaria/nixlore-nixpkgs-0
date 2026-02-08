From: "zwizwa" <zwizwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhsenv-bubblewrap: bad directory pattern match
Date: Sun, 08 Feb 2026 12:47:53 +0000
Message-ID: <487629.c3867115037@nixpkgs.nixlore.dev>
In-Reply-To: <487629@nixpkgs.nixlore.dev>
References: <487629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487629#issuecomment-3867115037
X-GitHub-Login: zwizwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is a bug. See line 239 in current unstable
https://github.com/NixOS/nixpkgs/blob/f3e67a29bbf0686994d93ce1c7e1b64055c489cd/pkgs/build-support/build-fhsenv-bubblewrap/default.nix

That `=~` is a pattern match, not a literal match.
```
      # loop through all directories in the root
      for dir in /*; do
        # if it is a directory and it is not ignored
        if [[ -d "$dir" ]] && [[ ! "''${ignored[@]}" =~ "$dir" ]]; then
          # add it to the mount list
          auto_mounts+=(--bind "$dir" "$dir")
        fi
      done
```
Should be the same for `/n` `/d` `/p` and `/e` because they will all match a directory in `ignored`.
The result is that the user's directories that somehow _pattern-match_ the directories in `ignored` do not get bind-mounted.
