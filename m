From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages.chickenEggs: Adapt update script to infrastructure changes
Date: Sat, 16 Aug 2025 18:29:19 +0000
Message-ID: <433457.c3193834921@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457#issuecomment-3193834921
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know exactly the context in which the code of this PR is supposed to be executed,

Currently this update script is being run manually, I would say around 4 times per year. Originally we wanted to automate this but because it is so infrequent I never saw the need to do this.

> The eggs-[456]-{all,latest} repositories (now available over HTTPS too)

Good to know, thanks.

> They are rather large (as they contain history) and cloning them over HTTPS can be inefficient/slow.

Currently, when I clone the `eggs-5-latest` https repo it downloads around 60MB. With the `--depth 2 git://` variant it is about half. Neither should put any significant burden on the CHICKEN infrastructure. This means we can now also use `nix-prefetch-git` with an encrypted transfer.

```
$ nix-prefetch-git --deepClone https://code.call-cc.org/eggs-5-latest
...
git revision is ad625454c7eb00faaf49071c3b5f3c92ffae7696
path is /nix/store/dxkrfz1sgma1311akabkis8p9fj9988g-eggs-5-latest
git human-readable version is -- none --
Commit date is 2025-08-15 20:42:42 +0200
hash is 0904r4zy81g8ca0pph8g9b5fp0k6xcvsjxvpw1mf8m61jp4clfhv
{
  "url": "https://code.call-cc.org/eggs-5-latest",
  "rev": "ad625454c7eb00faaf49071c3b5f3c92ffae7696",
  "date": "2025-08-15T20:42:42+02:00",
  "path": "/nix/store/dxkrfz1sgma1311akabkis8p9fj9988g-eggs-5-latest",
  "sha256": "0904r4zy81g8ca0pph8g9b5fp0k6xcvsjxvpw1mf8m61jp4clfhv",
  "hash": "sha256-GzrKyJXBVORq4Hd3qTfrZoLrykoPwXuBYugF5D/JBCQ=",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": true,
  "fetchTags": false,
  "leaveDotGit": false
}
```

This is the same as the unpacked tarball and we could just replace the `cd`-line with the nix store path result from that command. Then everything else could stay the same.

Overall I am not opposed to the index file proposal in this PR but I would like to keep the process as simple as possible such that if all of us loose interest in the maintenance of this then somebody else can pick it up easily.
