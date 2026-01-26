From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch to finalAttrs pattern
Date: Mon, 26 Jan 2026 10:54:19 +0000
Message-ID: <483882.c3798978738@nixpkgs.nixlore.dev>
In-Reply-To: <483882@nixpkgs.nixlore.dev>
References: <483882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483882#issuecomment-3798978738
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok i restored all files that used `finalAttrs.pname` and `finalAttrs.meta.homepage`

```fish
git restore (rg -F finalAttrs.pname (git st | grep modified: | string trim | cut -d ' ' -f 4) --files-with-matches)
```

these are the values that the changed files use from `finalAttrs`:
```fish
$ rg 'finalAttrs(\.[a-zA-Z0-9_-]*)+' (git st | grep modified: | string trim | cut -d ' ' -f 4) --only-matching | cut -d : -f 2 | sort -u
finalAttrs.meta.description
finalAttrs.meta.mainProgram
finalAttrs.src
finalAttrs.srcData
finalAttrs.src.gitRepoUrl
finalAttrs.src.meta
finalAttrs.src.meta.homepage
finalAttrs.src.name
finalAttrs.src.rev
finalAttrs.src.tag
finalAttrs.src.url
finalAttrs.src_v1_3_4
finalAttrs.srcWinDistributable
finalAttrs.version
finalAttrs.version_name
finalAttrs.versionSuffix
```
