From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Tue, 05 May 2026 13:26:18 +0000
Message-ID: <516579.rc3188756114@nixpkgs.nixlore.dev>
In-Reply-To: <516579.patch.a0f43a02ddbf@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev> <516579.patch.a0f43a02ddbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#discussion_r3188756114
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/wrapper-common/utils.bash b/pkgs/build-support/wrapper-common/utils.bash
> @@ -150,6 +150,14 @@ expandResponseParams() {
>      done
>  }
>  
> +function escapeResponseArgs() {
> +    for i in "$@"; do
> +        # Wrap the argument in double quotes and escape all backslashes and
> +        # double quotes.
> +        echo '"'"${i//[\\\"]/\\&}"'"'

- note for myself: the iteration is over the array, so independent of IFS 
- note for myself: the `//` in `{i//...}` means replace _all_ occurrences
- note for self: replaces either `\` or `"` with `\\` or `\"` resp.
- note for @henkkuli: unit tests can be added to `pkgs/test/cc-wrapper`, cf. e.g. `test-prepend-append-to-var` in `pkgs/test/stdenv/default.nix` for inspiration
- note for both: discuss running the test without full rebootstrap
