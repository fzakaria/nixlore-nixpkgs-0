From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: limit cutoff to max 1 day
Date: Sun, 20 Jul 2025 19:51:38 +0000
Message-ID: <426946.rc2217936027@nixpkgs.nixlore.dev>
In-Reply-To: <426946.rc2217930416@nixpkgs.nixlore.dev>
References: <426946@nixpkgs.nixlore.dev> <426946.rc2217930416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426946#discussion_r2217936027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -308,6 +313,7 @@ module.exports = async function ({ github, context, core, dry }) {
>              'is:open',
>              `updated:>=${cutoff.toISOString()}`,
>            ].join(' AND '),
> +          per_page: 100,

100 is the max!
