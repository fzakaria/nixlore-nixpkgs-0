From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] various: move toPythonApplications from by-name to avoid override weirdness
Date: Mon, 29 Dec 2025 09:16:29 +0000
Message-ID: <473624.c3695929599@nixpkgs.nixlore.dev>
In-Reply-To: <473624@nixpkgs.nixlore.dev>
References: <473624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473624#issuecomment-3695929599
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See reason for [8019b2d](https://github.com/NixOS/nixpkgs/commit/8019b2dfe50cc0df0e549cc33d09d6acc868bb3b) in #454559 discussion and specifically [#454559 (comment)](https://github.com/NixOS/nixpkgs/pull/454559#discussion_r2479168948). This commit allows all arguments to be overriden again

Just because a migration in one direction breaks the override interface we don't need to immediately migrate everything in the other direction. Since that override interface was not there to begin with, nobody is relying on it right now. Or in other words: The comment you referenced pointed out two problems: The *removal* of the existing override interface without replacement - and the fact that after the migration, there is no proper override interface for these packages. Both are problems, but only the latter is the case here, and I don't think it warrants this kind of migration right now.
