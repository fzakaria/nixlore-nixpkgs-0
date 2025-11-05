From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 13:53:27 +0000
Message-ID: <458604.rc2494611473@nixpkgs.nixlore.dev>
In-Reply-To: <458604.rc2494544936@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.rc2494544936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494611473
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -0,0 +1,129 @@
> [...]
> +            username,
> +          })
> +          return username
> +        } catch (e) {
> +          if (e.status !== 404) throw e
> +          log(
> +            `User ${username} cannot be requested for review because they don't exist or are not a repository collaborator, ignoring. Probably missed the automated invite to the maintainers team (see <https://github.com/NixOS/nixpkgs/issues/234293>).`,
> +          )

`log` is implemeted using `core.info`, so it should add annotations to the run:
https://github.com/NixOS/nixpkgs/blob/3369cb93e72f0a8faaf605cfc486eba1e4261d70/ci/github-script/bot.js#L142-L142

Maybe it would be nice for this specific log to show up as a warning or error annotation, though.
