From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Sun, 26 Jul 2026 08:18:13 +0000
Message-ID: <545734.rc3652080585@nixpkgs.nixlore.dev>
In-Reply-To: <545734.rc3650943789@nixpkgs.nixlore.dev>
References: <545734@nixpkgs.nixlore.dev> <545734.rc3650943789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734#discussion_r3652080585
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs b/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
> @@ -39,26 +43,118 @@ pub(super) struct Options {
>      pub(super) compress: bool,
>  }
> 
> -pub struct Cache(PathBuf);
> +pub struct Cache {
> +    path: PathBuf,
> +    /// Per-bucket-file locks to serialise concurrent upserts within one process (rayon threads).
> +    locks: Mutex<HashMap<PathBuf, Arc<Mutex<()>>>>,

`fetch_packuments`, the function which calls `cache.has_with_headers` and subsequently `cache.put` is calling the cache from an iterator created with [`into_par_iter`](https://docs.rs/rayon/latest/rayon/iter/trait.IntoParallelIterator.html) (into parallel iterator, this means the closure in  `try_for_each` may be called concurrently from rayon). 

As far as I can tell you actually do need the locks, a Mutex might be an appropriate choice depending on iff you expect bucket conflicts and how they will occur. This is also why your LLM generated the comment `Serialise upserts to the same bucket file across rayon threads.`. 

I won't review this further but please actually understand the code before you submit it, this was part of why I pointed to this in Matrix. The concurrent access source is literally pointed out in the comment above the (presumable) critical section.
