From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 19:16:38 +0000
Message-ID: <479767.r3667167726@nixpkgs.nixlore.dev>
In-Reply-To: <479767@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#pullrequestreview-3667167726
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> nixpkgs-review-gha still fails, so the memory requirements really seem to be higher. I don't have the time at the moment to directly compare before and after.
> 
> It would be great if we could fix this, since this will probably also prevent the update scripts of the `oss` packages from running and make reviewing IDE updates harder, but I'd still rather merge this to fix the cursor and scaling issues.

If there is an issue caused by some `env` attr that gets passed into the JDK derivation, that's worth investigating.

But this PR's actual diff is very small and seems trivially correct to me; when overriding `env` or any other derivation attr, you almost certainly want to preserve prev attrs rather than overriding them all.

I notice you were able to run nixpkgs-review-gha after all, so maybe it was a transient GHA runner issue rather than an actual package issue?

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
