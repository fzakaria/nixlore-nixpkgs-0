From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Mon, 16 Nov 2026 22:14:46 +0000
Message-ID: <589077.rc4592359892@nixpkgs.nixlore.dev>
In-Reply-To: <589077.rc4588827265@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev> <589077.rc4588827265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#discussion_r4592359892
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

> Do we agree that data loss is never acceptable, even in the context of security issues?

No? There is a lot of configuration state that modern software saves which would qualify for «data» in data loss, but would lose to fixing an actively exploited RCE. Downgrading a `git pull` bug from code execution to reflog loss (in the same circumstances) is clearly a win, although hopefully a better fix can be found soon afterwards.
