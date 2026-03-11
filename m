From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvz-portable{,-unwrapped}: init at 0.1.19
Date: Wed, 11 Mar 2026 07:10:50 +0000
Message-ID: <491173.c4036993981@nixpkgs.nixlore.dev>
In-Reply-To: <491173@nixpkgs.nixlore.dev>
References: <491173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491173#issuecomment-4036993981
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: now separate into two packages `pva-portable` and `pvz-portable-unwrapped` so that people can utilize the binary cache of `pvz-portable-unwrapped`. Also `gameAssets` accepts you to put an EXE file there to extract assets using `cabextract`. You can test building this:

```nix
pvz-portable.override { gameAssets = fetchurl {
  url = "https://web.archive.org/web/20220717170711/http://static-www.ec.popcap.com/binaries/popcap_downloads/PlantsVsZombiesSetup.exe";
  hash = "sha256-S0u00Z+2OeVpiYPjnXrQYcdme87BkFZWBTLHrQ1n0OQ=";
}; }
```

Actually... I may just set this as the default value of `gameAssets`? In some way this is legal. Downloading the file is legal because it was officially released by PopCap for public download. Simply using `cabextract` on it is not hacking, so it should be legal too. Playing `pvz-portable` is also obviously legal because it is just free software. Well of course we then need to mark the default `gameAssets` as `unfree` (instead of `unfreeRedistributable`) because redistributing those assets is illegal.
