From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Sun, 01 Feb 2026 14:50:42 +0000
Message-ID: <485846.rc2751323940@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.267a06951028@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.267a06951028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2751323940
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/package.json b/ci/github-script/package.json
> @@ -1,10 +1,17 @@
> [...]
>      "@actions/artifact": "2.3.2",
>      "@actions/core": "1.11.1",
>      "@actions/github": "6.0.1",
>      "bottleneck": "2.19.5",
>      "commander": "14.0.0"
> +  },
> +  "devDependencies": {
> +    "@types/node": "^22.0.0",

Node 24 is used by the github-script action, and is the current version of `nodejs` on `master`.

package-lock.json will also need to be updated, of course.

```suggestion
    "@types/node": "^24.0.0",
```
