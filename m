From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Tue, 03 Mar 2026 20:38:14 +0000
Message-ID: <428824.c3993405301@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-3993405301
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get all derivations that include that path you can run:
`nix-locate --at-root --type d --all --minimal /share/pixmaps`

And to generate a checklist of the files with nushell:
```nushell
nix-locate --at-root --type d --all --minimal /share/pixmaps 
  | split row "\n"
  | sort -v | each { |x|
      run-external "nix" "eval" $"nixpkgs#($x | str trim -c "(" | str trim -c ")" | str trim -c "." | str substring 0..-5).meta.position"
        | str substring 52.. 
        | split row ":"
        | get 0
    } 
  | str join "\n* [ ] "
```

This includes some that are not on your list, and your list will include some that are not on here because this will not include anything marked unfree.
