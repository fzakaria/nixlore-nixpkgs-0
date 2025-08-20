From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci/github-script/prepare: move more steps from workflow
Date: Wed, 20 Aug 2025 15:47:54 +0000
Message-ID: <435302.rc2288589415@nixpkgs.nixlore.dev>
In-Reply-To: <435302.patch.f94fd64d53b9@nixpkgs.nixlore.dev>
References: <435302@nixpkgs.nixlore.dev> <435302.patch.f94fd64d53b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435302#discussion_r2288589415
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -49,6 +49,9 @@ module.exports = async ({ github, context, core }) => {
>      )
>      core.setOutput('mergedSha', mergedSha)
>      core.setOutput('targetSha', targetSha)
> +
> +    core.setOutput('systems', require('../supportedSystems.json'))

What happens when `ci/github-script` is sparse checked-out without `ci/supportedSystems.json`?
