From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.types: small performance improvements
Date: Sat, 07 Nov 2026 22:56:22 +0000
Message-ID: <549252.r5815455866@nixpkgs.nixlore.dev>
In-Reply-To: <549252@nixpkgs.nixlore.dev>
References: <549252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549252#pullrequestreview-5815455866
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed it commit-by-commit. The commit messages mistakenly refer to continuation-passing when they mean eta-reduction. I didn't fix that.

I get the following wins on the minimal NixOS configuration we've been using.

1. 9k fewer envs
2. 9k few thunks
3. 7k fewer function calls
4. 17 fewer primops (lol)
5. 955 fewer attrsets

Pareto improvement.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
