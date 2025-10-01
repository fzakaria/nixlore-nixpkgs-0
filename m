From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 01 Oct 2025 15:08:34 +0000
Message-ID: <435964.c3356890831@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3356890831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin 

> For fetchers that do not have the fetchgit fallback now, are there real use cases needing fetchgit fallback?

When needing to pass args such as `fetchSubmodules` and `deepClone`  and still keeping the same fetcher (which handles the URL logic that doesn't need to be repeated in consuming derivation src builders). This is done with `fetchFromGitHub` 

> "snapshot" does not add more meaning, I think, because fetchFrom* fetchers almost all fetch snapshots.

Snapshot can add meaning by setting that this is fetching a snapshot offered by Savannah rather than being the best effort general-purpose fetcher from savannah which is competing with `fetchgit` and mirrors. 

> In addition, if we do that rename, what should be the new implementation of fetchFromSavannah?

There is no new implementation, this is still a deprecation in the sense that it is a symbolic deprecation. Savannah's cgit instance and their canonical savannah urls are not related by any sort of pattern we can take advantage of so it's difficult to extend `fetchFromSavannah` in a confident way. But it's not a vendoring of the functionality offered by said fetcher to be internally used in nixpkgs and not shared.


> Only use fetchFromSavannah when you really want to fetch snapshots. If possible, prefer fetchzip/fetchurl or fetchgit.

I don't think going down this route would be helpful in the long-term and it's also not the approach I want to take with fetcher documentation. For example "how" does one know when to prefer mirrors or fetchgit and "what" is a snapshot referring to (since it still leaves out the fact that these are served by their cgit instance). 

However, I agree that these sorts of recommendations about when to use certain fetchers are also needed. 

 Re: @philiptaron 

I also am in the same boat as @jian-lin in your second point (I'm a native english speaker so don't feel bad jian-lin for not understanding), you did say it was a collection of conflicting thoughts. I'm interested to hear your opinion specifically on the effects of renaming the savannah fetcher (allowing it to be shared with out-of-tree) while also implicitly discouraging its use as a general purpose fetcher via a rename.

---

At the very least I strongly agree that the documentation for the fetchers has room for improvement. I personally prefer if the fetchers were more verbose and technical so that one does not ever have the need to read the implementation to understand how to use the fetcher. 

But I also don't want to go down the route of `fetchFromSourcehut` which while being technical also feels too conversational as documentation. 

(`doc/build-helpers/fetchers.chapter.md`)
```markdown
## `fetchFromSourcehut` {#fetchfromsourcehut}

This is used with sourcehut repositories. Similar to `fetchFromGitHub` above,
it expects `owner`, `repo`, `rev` and `hash`, but don't forget the tilde (~)
in front of the username! Expected arguments also include `vc` ("git" (default)
or "hg"), `domain` and `fetchSubmodules`.

If `fetchSubmodules` is `true`, `fetchFromSourcehut` uses `fetchgit`
or `fetchhg` with `fetchSubmodules` or `fetchSubrepos` set to `true`,
respectively. Otherwise, the fetcher uses `fetchzip`.
```
