From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: don't add stale if issue was mentioned
Date: Mon, 15 Sep 2025 07:18:59 +0000
Message-ID: <443016.rc2348082338@nixpkgs.nixlore.dev>
In-Reply-To: <443016.patch.4c6b9993e642@nixpkgs.nixlore.dev>
References: <443016@nixpkgs.nixlore.dev> <443016.patch.4c6b9993e642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443016#discussion_r2348082338
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/labels.js b/ci/github-script/labels.js
> @@ -263,6 +263,8 @@ module.exports = async ({ github, context, core, dry }) => {
>                'assigned',
>                'commented', // uses updated_at, because that could be > created_at
>                'committed', // uses committer.date
> +              'connected',

I'm not sure about adding `connected`. I think a connection is added, when either:
- a comment is added with a reference, or
- the "relationship" is added in the left menu explicitly.

The first case would already be caught by other events. The second event seems more like a "editing metadata about something, without actually progressing it".

I think we should not add it.
