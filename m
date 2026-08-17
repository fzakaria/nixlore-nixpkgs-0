From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Mon, 17 Aug 2026 04:22:32 +0000
Message-ID: <455683.c5311763125@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#issuecomment-5311763125
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built the game on x86_64-linux and it seems to work but music fails to load:
> 
> ```
> [error]: Couldn't find music with id "cubyz:totaldemented/cubyz_remastered". Searched path "assets/cubyz/music/totaldemented/cubyz_remastered.ogg" and "/home/marcin/.cubyz/serverAssets/cubyz/music/totaldemented/cubyz_remastered.ogg"
> ```

Upstream issue i feel like, all the music is there
Some of it just happens to be in .flac, which the game doesn't attempt to play
https://github.com/PixelGuys/Cubyz/issues/2536

It's reportedly fixed, given that the issue is closed, but seems not
Opened a new one, i don't think transcoding music is something a package should be doing
https://github.com/PixelGuys/Cubyz/issues/3529

Edit: Nvm, apparently i just shouldn't have any flac files in game at all? I am pulling from the correct release i believe, so im not sure where they could possibly come from
```
  cubAssets = fetchFromGitHub {
    owner = "PixelGuys";
    repo = "Cubyz-Assets";
    tag = "0.3.5";
    hash = "sha256-rTisqHPvVvZmmsG44Z+860keaDu+cS3lLRBNm+uYT0w=";
  };
```
