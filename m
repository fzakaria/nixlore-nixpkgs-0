From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 06 Nov 2026 09:17:24 +0000
Message-ID: <569968.c6681466609@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6681466609
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same 12.15 index format change while bumping `pnpm_12` to 12.18.0 in #583739 (closing it in favour of this PR). Two findings that may matter here:

1. Dropping `package_index_alias` and `tarIntegrity` isn't enough for packages with git-hosted dependencies. 12.15+ also records `manifest` for codeload tarball entries. With that normalisation, a fresh fetch of `misskey.pnpmDeps` (hash computed with 12.9) still mismatches; only its two `codeload.github.com` entries differ. The integration test has no git deps, and nixpkgs-review reuses cached FOD outputs, so neither catches this.
2. Independent of the bump: `fetcherVersion = 4` outputs on darwin contain an empty `v11/links`, so v4 hashes differ between darwin and Linux. All 11 v4 `pnpm_12` users I fetched on both platforms differed; on v5 they all match.

If you'd rather update hashes than normalise, #583739's branch has all 16 `pnpm`/`pnpm_12` users updated (v4 ones moved to v5), verified on x86_64-linux and aarch64-darwin (cf on darwin only). Feel free to take the commits.

Also, the darwin sandbox shim bug (pnpm/pnpm#17750) is fixed upstream in pnpm/pnpm#17757, which will be in the first release after 12.18.0.
