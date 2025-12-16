From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 16 Dec 2025 14:19:31 +0000
Message-ID: <465497.rc2623476959@nixpkgs.nixlore.dev>
In-Reply-To: <465497.patch.7e085677f996@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev> <465497.patch.7e085677f996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#discussion_r2623476959
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -181,9 +181,26 @@ checkout_hash(){
> [...]
> +        fi
> +    } || {
> +        echo "ERROR: \`git fetch' failed." >&2
> +        # Git remotes using the "dumb" protocol does not support shallow fetch;
> +        # fall back to deep fetch if shallow fetch failed.
> +        # TODO(@ShamrockLee): Determine whether the transfer protocol is smart reliably.
> +        if [[ -z "$deepClone" ]] || [[ -z "$fetchTags" ]]; then
> +            echo "This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with \`--deep-clone' and \`--fetch-tags'..." >&2

To me, "Trying with \`--deep-clone' and \`--fetch-tags'" implies the script is going to try running something with those flags. I'd prefer this to be one of the below (no preference between them):

* "Trying as if \`--deep-clone' and \`--fetch-tags' had been specified" (i.e. clearly referring to the arguments given to `nix-prefetch-git`).
* "Trying with \`--tags' and without \`--depth=1'" (i.e. clearly specifying the change to the call the script is making).
