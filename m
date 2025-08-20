From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci/github-script/prepare: move more steps from workflow
Date: Wed, 20 Aug 2025 15:55:45 +0000
Message-ID: <435302.rc2288610120@nixpkgs.nixlore.dev>
In-Reply-To: <435302.rc2288589415@nixpkgs.nixlore.dev>
References: <435302@nixpkgs.nixlore.dev> <435302.rc2288589415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435302#discussion_r2288610120
X-GitHub-Login: philiptaron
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

This was a surprise to me! I think it would behoove us then to explicitly turn on cone mode, so that it becomes a little bit more obvious to the peruser that this is the behavior.
