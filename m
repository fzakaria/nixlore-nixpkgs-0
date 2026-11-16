From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 22:27:40 +0000
Message-ID: <589077.rc4592501142@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588827265@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588827265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4592501142
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -584,6 +587,114 @@ If a contributor does not want committers to push to their branch, they must unc
> [...]
> +A revert is justified in the following cases:
> +
> +- The change breaks evaluation, a build, or a NixOS test.
> +- The change breaks the channels or Hydra, or it blocks CI for other contributors.
> +- The change introduces a security exposure.
> +- The change breaks a valid use case, or a public interface on which the users rely.
> +  Examples include [public library functions](./lib), [module options](./nixos), and package `passthru` attributes.
> +- The change causes data loss, or it breaks existing user configuration and a fix cannot wait.

That's why I picked an example of data that the software in question already treats as trash (mistakenly, but that's beyond our scope to solve downstream)! Or I could offer localised log loss under the same circumstances as used by an active worm that wipes logs to make audit harder. I agree that there are cases where data loss is general enough to win, but the fewer time we say «never» without thinking hard about corner cases, the better.
