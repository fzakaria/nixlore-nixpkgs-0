From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: inherit license in wrapper
Date: Fri, 11 Sep 2026 16:48:29 +0000
Message-ID: <562151.r5181271614@nixpkgs.nixlore.dev>
In-Reply-To: <562151@nixpkgs.nixlore.dev>
References: <562151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562151#pullrequestreview-5181271614
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> In this case postgresql is unambiguously the primary package, and any plugins the user wants to install are discoverable with their own license information in their own ways.

I disagree. If you want postgresql only, you use `postgresql`, not the wrapper. The wrapper is the result of `postgresql.withPackages`. This is not like other wrappers, where the program is only actually usable with the wrapper at all. It is entirely fine without. This means that the user is able to identify postgresql's own license in its own way, too.

Imho it's better to not have any license associated with the wrapper, than having *just* the postgresql license there - that's heavily misleading. With that in mind I'll put a "Request changes" here, because I think the PR as-is, will make things worse here than they are.
