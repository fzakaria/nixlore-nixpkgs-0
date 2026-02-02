From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 18.6.4 -> 18.8.3
Date: Mon, 02 Feb 2026 18:11:06 +0000
Message-ID: <485732.c3836849024@nixpkgs.nixlore.dev>
In-Reply-To: <485732@nixpkgs.nixlore.dev>
References: <485732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485732#issuecomment-3836849024
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assets for `gitlab-ee` currently fail to build. Build log available here: https://gist.github.com/e1mo/ef5e601c099fe6c056865ff7f7ef3856

This was introduced in https://gitlab.com/gitlab-org/gitlab/-/commit/b798566125c7aaa57e95413532cc495572f3b91f for a frontend feature that has since been removed again (https://gitlab.com/gitlab-org/gitlab/-/commit/66b1c604fa402c88a12ba87152f78608b735dca9#line_9b25a2e17_46)

This look to me like a case of a merge gone wrong and the `yarn.lock` and the `package.json` being out of sync. As this part of the code base was already dropped for the 18.8 release we could just try to apply the patch that removes the feature. I don't think that this will have any effect on resulting GitLab application, but if the patch doesn't apply cleanly this would a bit of a pain to manually patch out.
