From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Mon, 29 Jun 2026 19:25:28 +0000
Message-ID: <513940.c4836191077@nixpkgs.nixlore.dev>
In-Reply-To: <513940@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#issuecomment-4836191077
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately that doesn't work, because `withPackages` looses `overrideAttrs`. We tried to fix that in #488692, but failed - the interactions between `withPackages` and overriding are more complicated.

In #536758 I fixed that again and with that... the need for `buildPostgresql` vanishes, I can build `orioledb` just like this via `.overrideAttrs`.

The first 3 commits in this PR are now from #536758, followed by the `pkgsStatic` change which is still on its way through staging. I then kept two commits which reduce indentation for `generic.nix` a lot - and after that it's only building `orioledb`, no need to expose the builder manually anymore.

I am still going to test this end-to-end, but this looks a lot better now.
