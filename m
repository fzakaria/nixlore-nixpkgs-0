From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode: add hicolor icon
Date: Fri, 13 Mar 2026 16:34:53 +0000
Message-ID: <474772.c4056424454@nixpkgs.nixlore.dev>
In-Reply-To: <474772@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772#issuecomment-4056424454
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the same time I understand that we shouldn't backport PRs that are not related to security, but on the other end, in case of security issue in vscode, we might have conflicting situation in the future.
> 
> So, I don't have a strong opinion here.
> 
> @sarahec WDYT ?

Personally, I'd skip this backport. If there's a security issue that requires backporting a future release, we can incorporate this into that backport.

My concern is for our users who depend on a stable environment (with occasional security fixes). Financial services, for example, requires all updates to be vetted before passing along to their employees. (And they use nix so they can ensure a consistent environment where everything in use has been verified as free from security issues.) That effort is justifiable if we're fixing a security issue, but for a cosmetic change...?

Pushing a later vscode/etc. into 25.11 also affects plugin compatibility. Downstream users will have to change or rebuild their setup to fix this. Again, we're generating downstream work all out of proportion to the value of the change.
