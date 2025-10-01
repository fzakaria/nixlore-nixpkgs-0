From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Wed, 01 Oct 2025 13:11:39 +0000
Message-ID: <444973.rc2394529565@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366282364@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366282364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2394529565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -430,14 +430,14 @@ gitGraph
> [...]
> -| Critical security fixes | ✔️ for non-mass-rebuilds | ✔️ for mass-rebuilds | ❌ |
> -| Automatically merged into | `staging-next` | `staging` | - |
> -| Manually merged into | - | `master` | `staging-next` |
> +| branch | `master` | `staging-next` | `staging` | [`batch-with-kernel-updates`](#test-driver-rebuild) |
> +| --- | --- | --- | --- | --- |
> +| Used for development | ✔️ | ❌ | ✔️ | ✔️ |
> +| Built by Hydra | ✔️ | ✔️ | ❌ | ❌ |
> +| [Mass rebuilds][mass-rebuild] | ❌ | ⚠️  Only to fix Hydra builds | ✔️ | ❌ (except kernel changes) |

So what I'm trying to get at here is that we want changes in this branch that are mass-rebuilds, either because of kernel stuff or because of many test rebuilds. AFAIK ruff falls into the latter. So it's not a "classical" rebuild, but the kind of rebuild of tests we want to deal with in this branch. Is it clear, what I'm trying to get at?

This is actually a counterpoint for changing the behavior of the rebuild-tests label (https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2394520313) since we can now differentiate between

* mass-rebuild, touches many packages (i.e. goes to staging, unless kernel stuff)
* mass-rebuild of tests, but not a mass-rebuild that qualifies for staging (go to batch-with-kernel-updates)
