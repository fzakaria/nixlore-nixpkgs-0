From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Tue, 23 Jun 2026 18:35:09 +0000
Message-ID: <534652.rc3462063473@nixpkgs.nixlore.dev>
In-Reply-To: <534652.rc3461547300@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.rc3461547300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3462063473
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,143 @@
> [...]
> +  if (typeof item.draft === 'boolean') return item.draft
> +
> +  const last = [...events]
> +    .filter(({ event }) =>
> +      ['convert_to_draft', 'ready_for_review'].includes(event),
> +    )
> +    .sort((a, b) => new Date(a.created_at) - new Date(b.created_at))
> +    .at(-1)

I confirmed that item.draft is always present so  deleted isCurrentlyDraft entirely, replaced with if (item.draft).
