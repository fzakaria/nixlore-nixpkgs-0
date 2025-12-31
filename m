From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Wed, 31 Dec 2025 06:42:45 +0000
Message-ID: <470517.rc2654896585@nixpkgs.nixlore.dev>
In-Reply-To: <470517.patch.40f1b80ac713@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev> <470517.patch.40f1b80ac713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#discussion_r2654896585
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs b/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs
> @@ -115,13 +123,27 @@ impl Cache {
> [...]
> -        write!(file, "{:x}\t{data}", Sha1::new().chain(&data).finalize())?;
> +        let mut file = File::options()
> +            .append(true)
> +            .create(true)
> +            .open(&index_path)?;
> +
> +        // cacache format uses newline as entry separator (see cacache entry-index.js)
> +        // Only add newline prefix if file already has content, to maintain backwards compatibility

```suggestion
        // Only add newline prefix if file already has content, to maintain backwards compatibility with previous versions of prefetch-npm-deps, which handled this case incorrectly.
```
for posterity of what we’re maintaining back compat with.

(I’m very willing to always write newline prefix for cache ver >= 2, btw, though you’d have to plumb the version through and idk if that’s worth it at this point.)
