From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Mon, 27 Jul 2026 14:37:17 +0000
Message-ID: <545734.rc3658177926@nixpkgs.nixlore.dev>
In-Reply-To: <545734.rc3650943789@nixpkgs.nixlore.dev>
References: <545734@nixpkgs.nixlore.dev> <545734.rc3650943789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734#discussion_r3658177926
X-GitHub-Login: bendlas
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

You're right about the lock. However, this PR didn't introduce any parallelism, so why didn't we need the lock before? Looking into this question, [sent me down a bit of a rabbit hole](https://github.com/NixOS/nixpkgs/issues/471535#issuecomment-5092430648), but bottom line:

If we already need to be dealing with locks, I think it would be best to base our locking scheme on `flock(2)`, in such a way that we enable parallel runs.

Naively implemented, that would mean protecting the content download also from the index bucket lock (which should be good enough in practice). An accurate implementation would download to locked temporary files, named after their cache key
