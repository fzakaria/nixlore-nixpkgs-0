From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Fri, 12 Jun 2026 21:20:52 +0000
Message-ID: <526068.c4695555757@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4695555757
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh... doing

```nix
  formatKeyValue =
    indent: n: v:
    primitiveLinesFor indent n v ++ sectionLinesFor indent n v;
```

and calling it like this

```nix
flatten (mapAttrsToList (formatKeyValue "") remainingSettings)
```

just undoes all the ordering this PR is meant to achieve (placing globals first) since the one `mapAttrsToList` call sorts everything by name and then calls `formatKeyValue` on everything one by one

meanwhile this:

```nix
      ++ flatten (mapAttrsToList (primitiveLinesFor "") remainingSettings)
      ++ flatten (mapAttrsToList (sectionLinesFor "") remainingSettings)
```

works fine because we're grouping by type before calling `*LinesFor` directly

I'm just going to drop `formatKeyValue` for now because I can't think of a nicer fix, open for suggestions ofc
