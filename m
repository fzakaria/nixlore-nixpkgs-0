From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [wip] add typecheck to github-script actions
Date: Tue, 11 Nov 2025 10:13:29 +0000
Message-ID: <460627.rc2513631354@nixpkgs.nixlore.dev>
In-Reply-To: <460627.patch.4b1911c6198e@nixpkgs.nixlore.dev>
References: <460627@nixpkgs.nixlore.dev> <460627.patch.4b1911c6198e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460627#discussion_r2513631354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
> @@ -524,14 +564,20 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +            // Safe because of fallback chain ending in 0
> +            const anyEvent = /** @type {any} */ (event)
> +            return new Date(
> +              anyEvent.updated_at ??
> +                anyEvent.created_at ??
> +                anyEvent.submitted_at ??
> +                anyEvent.committer?.date ??
> +                0,

potentially we want to throw an error here?
