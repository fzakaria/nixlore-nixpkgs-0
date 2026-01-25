From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: update themes dependency, fix build
Date: Sun, 25 Jan 2026 06:15:02 +0000
Message-ID: <482348.c3796064736@nixpkgs.nixlore.dev>
In-Reply-To: <482348@nixpkgs.nixlore.dev>
References: <482348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482348#issuecomment-3796064736
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev thanks a lot for the patch. I updated my flake and tested today with:

```
{ pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    package = pkgs.pkgs-unstable.ghostty-bin;
    settings = {
      theme = "nord";
      font-size = 16;
      font-family = "Comic Code Ligatures";
      command = "/run/current-system/sw/bin/tmux";
      adjust-cell-height = "50%";
      font-thicken = true;
      font-thicken-strength = 120;
    };
  };
}
```

But it is still getting the error on `x86_64-linux`:

```
       error: Package ‘ghostty-bin-1.2.3’ in /nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source/pkgs/by-name/gh/ghostty-bin/package.nix:92 is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-linux"
         package.meta.platforms = [
           "x86_64-darwin"
           "aarch64-darwin"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
```

Any idea?
