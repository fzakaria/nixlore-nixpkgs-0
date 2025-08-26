From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Tue, 26 Aug 2025 14:34:20 +0000
Message-ID: <437085.c3224437435@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3224437435
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's another question I've been mulling: how do we ensure coherence between the GitHub ID and the name? I've been doing spot checks using `gh api /user/<id>` and seeing that at the time of commit, the name matches what's in the maintainer list and is the ID on the PR, but because this is under the user's control asynchronously with everything, it feels quite fragile to me.
>
> Do you have any thoughts on how to bulk up the testing here?

This is a case of the githubId having a typo: https://github.com/NixOS/nixpkgs/pull/264035

I think the best approach is to consider the githubId the source of truth, and to verify in CI that the name and id match when a _new_ maintainer entry is added.
