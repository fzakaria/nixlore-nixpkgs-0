From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Sun, 12 Oct 2025 11:11:29 +0000
Message-ID: <451168.rc2423590791@nixpkgs.nixlore.dev>
In-Reply-To: <451168.rc2423201815@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev> <451168.rc2423201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#discussion_r2423590791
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

The logic to detect the merge comment has been factored out in a shared utility function.
