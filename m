From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 16:47:45 +0000
Message-ID: <435596.rc2291622503@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291622503
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -51,6 +51,107 @@ module.exports = async ({ github, context, core, dry }) => {
> [...]
> +        candidates = [nextCandidate]
> +    }
> +
> +    core.info(
> +      `The base branches for this PR are:\ngithub: ${base.ref}\ncandidates: ${candidates.map(({ branch }) => branch).join(',')}`,
> +    )
> +
> +    const real = candidates[0]

We've used `candidates[0]` a lot before getting here. Could we define this constant earlier so that it can be used there as well? _EDIT: Ah, I see. We're mutating the `candidates` variable. Nevermind._

---

Also: do we handle `candidates` being empty anywhere?
