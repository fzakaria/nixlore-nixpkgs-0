From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 08 Aug 2025 16:02:19 +0000
Message-ID: <428377.c3168407259@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#issuecomment-3168407259
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've extracted the substitution logic into a separate package and rebased the branch on top of master to resolve a conflict.

Could you please point me to the argument against adding logic to FOD? We seem to run rather complex computations in them anyway (e.g. any `git clone`), so what's one more `sed` going to do?

I'm not against moving this outside of FODs, but there would be a problem of getting data for `export-subst`. In the current state, we're fetching it from the GitHub API, but outside of FOD, we'd have to make users provide all this data somehow, which would force package maintainers to keep this set of parameters up to date somehow.
As for API, I'd prefer to keep it in `fetchFromGitHub` and add these layers of derivations inside of it. I think it would keep API for package maintainers simple.
