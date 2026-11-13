From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git-lfs` fails to build if Git has `withBreakingChanges = true`
Date: Fri, 13 Nov 2026 08:16:07 +0000
Message-ID: <571745.c6847756932@nixpkgs.nixlore.dev>
In-Reply-To: <571745@nixpkgs.nixlore.dev>
References: <571745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571745#issuecomment-6847756932
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure here seems to be that the git-lfs test suite assumes the default branch name is "master", and one of the breaking changes is swapping that to "main". That wants reporting upstream, but setting global Git config to use "master" as the default branch seems to get the build passing.
