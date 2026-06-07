From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Sun, 07 Jun 2026 07:35:35 +0000
Message-ID: <487838.c4641810470@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#issuecomment-4641810470
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `functionName` sounds a bit too generic.
>
> That is intentional. I want to cover any potential usage inside function not named `fetchFrom<provider>`.

Still, the `functionName` attribute will eventually be passed to the result FOD and become part of its `drvArgs`. The user would see something like `hello.src.functionName`, which might not be totally clear which "function" it refers to.

According to the Nixpkgs Reference Manual, a "build helper" refers to a function that returns a derivation.

Philip proposed to rename it to a "constructor" in PR conversation https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1919168733 and later https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2852410965 Such proposal has not been filed formally, but it results in the naming decision of the `constructDrv` argument of `lib.extendMkDerivation`.

(GitHub's review comment displaying is now broken ( https://github.com/orgs/community/discussions/195095 ), so one is unable to view the first link. The main arguments can be viewed in the second link.)
