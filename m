From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 16 Dec 2025 16:52:32 +0000
Message-ID: <465497.rc2624033767@nixpkgs.nixlore.dev>
In-Reply-To: <465497.rc2623609401@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.rc2623609401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2624033767
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -253,11 +270,24 @@ clone(){
> [...]
> -    if test -n "$fetchTags"; then
> +    # The fetched tags are potentially non-reproducible, as tags are mutable parts of the Git tree.
> +    #
> +    # `deepClone` used to effectively imply `fetchTags`.
> +    # We avoid such behaviour to enhance the `postCheckout` reproducibility,
> +    # while keeping the old behaviour for `.git` for backward compatibility purposes.
> +    # In bash, `&&` doesn't take precedence over `||``, and they are evaluated left-to-right.
> +    if [[ -n "$deepClone" ]] && [[ -n "$leaveDotGit" ]] || [[ -n "$fetchTags" ]]; then

> Although it might be even clearer to be more explicit about the behaviour, by adding something like the below immediately after parsing the command-line arguments:
> 
> ```
> # For backward compatibility purposes, fetch tags if both deepClone and leaveDotGit are specified.
> if [[ -z "$fetchTags" && -n "$deepClone" && -n "$leaveDotGit" ]]; then
>     fetchTags=true
> fi
> ```

That is a lot more clearly, but it unfortunately changes the `print_results` output.

Maybe we can define a `fetchTagCompat` variable to address this.
