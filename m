From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Fri, 04 Sep 2026 02:02:32 +0000
Message-ID: <554366.rc3930255771@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3930255771
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
> @@ -18,6 +22,16 @@ buildGoModule (finalAttrs: {
>      hash = "sha256-4yQ3RRJbOfMaqjJJ6CRRN7TuaYY8ScLXxMZPd4tWPwk=";
>    };
>  
> +  patches = [
> +    # bugfix to avoid creating parent directory on start
> +    # remove when https://codeberg.org/git-pages/git-pages/pulls/258 is available in the release
> +    (fetchpatch2 {

```suggestion
    (fetchpatch {
```

While it's exceedingly unlikely that git-pages will get enough commits that the auto-generated `index 2619449..e08ff92 100644` line changes to use more digits in the hash, I would rather we avoid more of these known fragile patterns. See:

- https://github.com/NixOS/nixpkgs/issues/257446

(The mention of "commit" hashes was in error - in reality it is the blob hashes)

I'm not aware of a way for Codeberg/Forgejo to generate a `?full_index=1` patch, but that would also be an alternative.
