From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 08:18:43 +0000
Message-ID: <451168.rc2423400714@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201815@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423400714
X-GitHub-Login: wolfgangwalther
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

It is taken almost 1:1 from the existing code-base, yes. I just improved the regex for codeblocks to support these with other lengths than 3.
