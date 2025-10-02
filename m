From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Thu, 02 Oct 2025 17:52:50 +0000
Message-ID: <444973.rc2399615426@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366282364@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366282364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2399615426
X-GitHub-Login: fabianhjr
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

Another alternative might be to add a footnote if spacing in a table cell is an issue.

Eg,

```
❌ †

† Except changes that cause no more rebuilds than kernel updates
```
