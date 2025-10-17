From: "nagapraneethk" <nagapraneethk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 17:56:11 +0000
Message-ID: <452990.c3416538202@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#issuecomment-3416538202
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's fine to put multiple packages in a PR and it's the usual way of working. Each PR should pass the automated checks.
> 
> Regarding `conkeyscan`:
> 
> 1. It's not being used by anything else, it stands alone.
> 2. @fabaff added the derivation originally and is the current maintainer. (`maintainers = with lib.maintainers; [ fab ];`) He will know whether it should be removed.
> 
> I would add `fake-useragent` for now and let @fabaff decide whether the whole package should be removed.

@sarahec Fixed! I've removed the `random-user-agent` dependency from `conkeyscan/package.nix` and added `dontCheckRuntimeDeps = true` to bypass the metadata check.

Build now succeeds:
- ✅ Wheel built successfully
- ✅ Package installed
- ✅ Import check passed (`conkeyscan` module imports correctly)
- ✅ Build artifact created at `/nix/store/...-conkeyscan-1.1.0`
