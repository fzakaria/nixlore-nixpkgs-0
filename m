From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Tue, 30 Sep 2025 21:53:53 +0000
Message-ID: <435964.c3353920344@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3353920344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `doc/build-helpers/fetchers.chapter.md`

```markdown
## `fetchFromGitiles` {#fetchfromgitiles}

This is used with Gitiles repositories. The arguments expected are similar to `fetchgit`.

## `fetchFromBitbucket` {#fetchfrombitbucket}

This is used with BitBucket repositories. The arguments expected are very similar to `fetchFromGitHub` above.

## `fetchFromSavannah` {#fetchfromsavannah}

This is used with Savannah repositories. The arguments expected are very similar to `fetchFromGitHub` above.

## `fetchFromRepoOrCz` {#fetchfromrepoorcz}

This is used with repo.or.cz repositories. The arguments expected are very similar to `fetchFromGitHub` above.
```

I see what you mean, and I think the underlying issue is a documentation/presentation one in that case and the fact that the `fetchFrom` listed here (besides Savannah which I will get into) do not have options that allow converting to a fetchgit in the same way `fetchFromGitHub` does so the expectation for fetchers seems to be more opaque than it should be. At the very least, the documentation for these fetchers should clearly explain how these sources are being fetched from a technical standpoint, the only way to know that something like `fetchFromSavannah` fetches a cgit snapshot hosted by the savannah team is by reading the fetcher implementation (or either putting in an argument that could be used in fetchFromGitHub and realizing it doesn't work). I'm also interested on working on this as well.

>   `fetchFromRepoOrCz` is almost identical to `fetchFromSavannah`

I still think `fetchFromSavannah` should be retired/renamed since in Savannah's case, most packages have release mirrors that should be used instead and if that can't be used, then a fetchgit on the canonical Savannah URL (distinct from the cgit instance) can be used instead.

For example: in the case of Bitbucket's implementation (`pkgs/build-support/fetchbitbucket/default.nix`) there's an opportunity to extend this to be identical with `fetchFromGitHub` this can't be done for Savannah as easily because the savannah urls and the cgit urls are not related. This and the fact that Savannah advertises release mirrors is what sets apart from other fetchers.

`fetchSavannahSnapshot` in my opinion better advertises the fact that Savannah offers snapshot support for downloading sources and the purpose and technical detail behind the fetcher becomes clear and it doesn't get placed on the same semantic/technical level as `fetchFromGit{Hub,Lab,etc}`

Since @philiptaron last mentioned being in favor of this patch, what is your opinion on the right step forward?
