From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/bot: request reviewers
Date: Wed, 05 Nov 2025 13:39:35 +0000
Message-ID: <458604.rc2494544936@nixpkgs.nixlore.dev>
In-Reply-To: <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
References: <458604@nixpkgs.nixlore.dev> <458604.patch.e68b0aef13a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458604#discussion_r2494544936
X-GitHub-Login: balsoft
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

While we're at it, is it possible to turn this into a warning on the GH Actions interface?
