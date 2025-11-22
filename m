From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 19:59:08 +0000
Message-ID: <464046.rc2553328406@nixpkgs.nixlore.dev>
In-Reply-To: <464046.rc2553299830@nixpkgs.nixlore.dev>
References: <464046@nixpkgs.nixlore.dev> <464046.rc2553299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464046#discussion_r2553328406
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -46,7 +46,7 @@ module.exports = async ({ github, context, core, dry }) => {
>            name: 'maintainers',
>          })
>        ).data.artifacts[0]
> -      if (!artifact) continue
> +      if (!artifact || artifact.expired) continue

It seems that at least one artifact only lasts for a day? The artifact at https://api.github.com/repos/NixOS/nixpkgs/actions/artifacts/4637764060 (which was what was requested in https://github.com/NixOS/nixpkgs/actions/runs/19594659032/job/56117676960) has:

```json
{
  "id": 4637764060,
  "url": "https://api.github.com/repos/NixOS/nixpkgs/actions/artifacts/4637764060",
  "archive_download_url": "https://api.github.com/repos/NixOS/nixpkgs/actions/artifacts/4637764060/zip",
  "expired": true,
  "digest": "sha256:a798dbedc6cdccbc919226532d58c858aa6602115c56459627cd79e05d086922",
  "created_at": "2025-11-21T08:32:44Z",
  "updated_at": "2025-11-21T08:32:44Z",
  "expires_at": "2025-11-22T08:32:43Z",
  "workflow_run": {
    "id": 19564664797,
    "repository_id": 4542716,
    "head_repository_id": 4542716,
    "head_branch": "master",
    "head_sha": "9fe0d00db1794fe493677b1abe9ca6d08965f4d1"
  }
  ...
}
```
