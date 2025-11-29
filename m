From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spotify
Date: Sat, 29 Nov 2025 22:30:57 +0000
Message-ID: <465676.c3591991243@nixpkgs.nixlore.dev>
In-Reply-To: <465676@nixpkgs.nixlore.dev>
References: <465676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465676#issuecomment-3591991243
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As quick fix you can add as this as overlay (or override package directly):
```nix
  spotify = prev.spotify.overrideAttrs (oldAttrs: {
    src =
      if (prev.stdenv.isDarwin && prev.stdenv.isAarch64) then
        prev.fetchurl {
          url = "https://web.archive.org/web/20251029235406/https://download.scdn.co/SpotifyARM64.dmg";
          hash = "sha256-0gwoptqLBJBM0qJQ+dGAZdCD6WXzDJEs0BfOxz7f2nQ=";
        }
      else
        oldAttrs.src;
  });
```
