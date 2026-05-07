From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: Label failed backports
Date: Thu, 07 May 2026 17:52:50 +0000
Message-ID: <517744.rc3203614290@nixpkgs.nixlore.dev>
In-Reply-To: <517744.patch.afb1bec526ad@nixpkgs.nixlore.dev>
References: <517744@nixpkgs.nixlore.dev> <517744.patch.afb1bec526ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517744#discussion_r3203614290
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -82,3 +82,16 @@ jobs:
>                issue_number: context.payload.pull_request.number,
>                labels: [ '8.has: port to stable' ]
>              })
> +
> +      - name: "Add 'has: failed backport' label"
> +        if: steps.backport.outputs.was_successful == 'false'

I'd prefer to avoid copy-pasting the entire step and instead pass in whether `steps.backport` was successful via `env`. We can then use a JavaScript conditional to decide which label(s) to apply.

E.g.
```js
const label =
  process.env.SUCCESS === "true"
  ? "8.has: port to stable"
  : "8.has: failed backport"
```
