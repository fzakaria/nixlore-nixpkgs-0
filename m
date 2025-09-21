From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 13:52:00 +0000
Message-ID: <444973.rc2366240644@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366240644
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -430,14 +430,14 @@ gitGraph
> [...]
> +| branch | `master` | `staging-next` | `staging` | [`batch-with-kernel-updates`](#test-driver-rebuild) |
> +| --- | --- | --- | --- | --- |
> +| Used for development | ✔️ | ❌ | ✔️ | ✔️ |
> +| Built by Hydra | ✔️ | ✔️ | ❌ | ❌ |
> +| [Mass rebuilds][mass-rebuild] | ❌ | ⚠️  Only to fix Hydra builds | ✔️ | ❌ (except kernel changes) |
> +| Critical security fixes | ✔️ for non-mass-rebuilds | ✔️ for mass-rebuilds | ❌ | ✔️ |
> +| Automatically merged into | `staging-next` & `batch-with-kernel-updates` | `staging` | - | - |
> +| Manually merged into | - | `master` | `staging-next` | - |

I think "manually merged into" refers to the PR that will do that... so this should be:

```suggestion
| Manually merged into | - | `master` | `staging-next` | `master` |
```
