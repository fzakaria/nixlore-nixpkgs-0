From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 16 May 2026 00:08:38 +0000
Message-ID: <520522.rc3251595275@nixpkgs.nixlore.dev>
In-Reply-To: <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3251595275
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviewed.yml b/.github/workflows/reviewed.yml
> @@ -15,3 +15,31 @@ jobs:
> [...]
> +                user_login: review.user?.login,
> +              },
> +            }))
> +
> +      - uses: actions/upload-artifact@043fb46d1a93c77aae656e7c1c64a875d1fc6a0a # v7.0.1
> +        with:
> +          name: review-info
> +          path: review-info.json

Probably worth setting `archive: false` to avoid zip-archiving the JSON. This makes it easier to debug in browsers, for example. Any compression is likely negligible anyway.

FYI, if you set `archive: false`, then name is ignored and `path` is used to define the name. Therefore you'll have to update the _download_ step's `name` filter to include the `.json` suffix.
