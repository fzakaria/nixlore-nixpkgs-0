From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 10 Dec 2025 16:51:28 +0000
Message-ID: <453904.rc2607452937@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2606744629@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2606744629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2607452937
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
> @@ -0,0 +1,879 @@
> [...]
> +Deno will read this header and fetch the `.d.ts` file at the `<url>` and add
> +that file to the local cache folder.
> +
> +Deno will recursively fetch all imported `.d.ts` files in that
> +entrypoint-`.d.ts` file.
> +
> +The `<url>` can be a relative path, which then has to be resolved respective to
> +the URL, the fetch call was made to.

Due to the sheer complexity of the deno dependency eco system, I opted to collect all the relevant information for maintainers in the readme. features that haven't been implemented yet also count towards that.

putting this info in a comment in this PR is a safe way to not find it again in a year, and make it not very discoverable for new maintainers of this code. same foes for an issue. also that issue would probably need to stay open for an unknown amount of time, since I don't plan to implement these any time soon. and sooner or later a nixpkgs maintainer will probably find that issue and wonder whether it shouldn't be closed, since it's just laying around.

on the other hand having all this information in bundled together in one place, right next to the code seems like the best choice to me.

Edit: another argument for committing this documentation is that it can be a living document that is updated as time passes and changes can be tracked back. This is especially useful, when deno upstream changes things and it becomes unclear to a maintainer what upstream state the current implementation was even based on.
