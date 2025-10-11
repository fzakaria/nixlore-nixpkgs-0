From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sat, 11 Oct 2025 23:08:07 +0000
Message-ID: <451168.rc2423201815@nixpkgs.nixlore.dev>
In-Reply-To: <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.patch.89ace76ff11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423201815
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -0,0 +1,249 @@
> [...]
> +      ['commented', 'reviewed'].includes(event) &&
> +      // The merge command must be on a separate line and not within codeblocks or html comments.
> +      // Codeblocks can have any number of ` larger than 3 to open/close. We only look at code
> +      // blocks that are not indented, because the later regex wouldn't match those anyway.
> +      (body ?? '')
> +        .replace(//gms, '')
> +        .replace(/(^`{3,})[^`].*?\1/gms, '')
> +        .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/m) &&

Duplicated logic – would be great to factor out.

Is this 1:1 from the existing merge bot codebase? I’m tempted to talk about using an actual parser, but it probably doesn’t make sense if this is how it’s done already; in the long run I hope we’ll have a non‐comment‐oriented flow anyway :)
