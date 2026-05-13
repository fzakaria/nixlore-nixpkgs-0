From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use the bundled Electron in Obsidian binary instead of from nixpkgs
Date: Wed, 13 May 2026 20:13:56 +0000
Message-ID: <519466.c4444860219@nixpkgs.nixlore.dev>
In-Reply-To: <519466@nixpkgs.nixlore.dev>
References: <519466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519466#issuecomment-4444860219
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just figured out everything. The bug that I described is not caused by any "patch" from Obsidian team. It is caused by `nixpkgs-unstable` update timing. Last time I update my flakes was last month, at that time, the Obsidian derivation was:

```nix
  fetchurl,
  lib,
  makeWrapper,
  electron,
  makeDesktopItem,
  imagemagick,
  autoPatchelfHook,
  writeScript,
  _7zz,
  commandLineArgs ? "",
}:
```

`electron` defaults to Electron 41 while Obsidian is using 39. Causing severe version mismatch.

In #510075, Electron was pinned at 39. But since that happened after my update, my version stopped at the broken 41 version. I didn't know the update and assumed I was seeing the bug with Electron 39 when making this PR.

The correct fix is simply updating my flakes.

I feel extremely sorry about the back and forth and my unreasonable allegations. Please forgive my ignorance and arrogance during the discussion on this issue. I will close this PR right now and there won't be more PRs about this.
