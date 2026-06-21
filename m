From: "sophiebsw" <sophiebsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: init at 9.3.66
Date: Sun, 21 Jun 2026 21:28:10 +0000
Message-ID: <529294.c4763341859@nixpkgs.nixlore.dev>
In-Reply-To: <529294@nixpkgs.nixlore.dev>
References: <529294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529294#issuecomment-4763341859
X-GitHub-Login: sophiebsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NixOS/nixpkgs-vet Hi, I am sorry to bother you but I cannot seem to figure out how to add the requested `strictDeps = true;` and `__structuredAttrs = true;` whilst using `appimageTools` that are necessary for this application. At least in the current iteration of the PR they seemingly are present, but the vetting tool tells me something remains wrong. I have been unable to find documentation that would help me ahead with this, is there anywhere you can direct me to look?

I looked into this and it seems like the issue comes from the fact that appimageTools.wrapType2 doesn't pass `strictDeps` / `__structuredAttrs` into the underlying `buildFHSEnv` (you can see this in `build-support/appimage/default.nix`). I think this issue exists on multiple levels, as it seems like `buildFHSEnv` doesn't pass those attributes into the final derivation either.

I found this from: https://github.com/NixOS/nixpkgs/pull/525187/changes#r3383796358, which seems to have the same issue. I implemented a version of their workaround (along with some other changes) at https://github.com/sophiebsw/nixpkgs/tree/add-archon-lite, if you want to apply some or all of the patches I made in that branch. I cannot fully verify accuracy/correctness of my patches (or even assessment of the issue), but I can confirm that nixpkgs-review and nixpkgs-vet both succeed against it, and the app seems to launch correctly.

I'm unsure of the conventions around this kind of workaround, as it is essentially trying to dodge the failing vet, but in order to implement these attributes correctly it requires a larger PR to the underlying build tools. However, I would be hopeful that this package will be available soon given that FFLogs plans to drop support for the old uploader on the 29th.

Also relevant is https://github.com/NixOS/nixpkgs/pull/498806, and some of the comments on that PR.

Apologies if I did anything wrong, this is my first time making any kind of contribution.
