From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 16:07:26 +0000
Message-ID: <444973.rc2366291799@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366287192@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366287192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366291799
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,57 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +* __SQUASH__ the changes into the `linux: init at …` commit.
> +* If a new hardened is available:
> +  * Instantiate a `linux_X_Y_hardened = hardenedKernelsFor kernels.linux_X_Y { };` in `kernels` and
> +    `linux_X_Y_hardened = hardenedKernelFor kernels.linux_X_Y { };` in the `packages`-section.
> +  * Make sure to remove the hardened variant of the previous kernel version unless it's LTS.
> +    We only support the latest and latest LTS version of hardened.
> +* If no new hardened kernel is available:
> +  * Keep the previously latest kernel until its mainline pendant gets removed.

Oops, I think a bit of my German (or German word stolen from the French to be precise) slipped into the text here, sorry :see_no_evil:
