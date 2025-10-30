From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Thu, 30 Oct 2025 22:26:19 +0000
Message-ID: <457006.rc2479671458@nixpkgs.nixlore.dev>
In-Reply-To: <457006.patch.fa73a6ee9176@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev> <457006.patch.fa73a6ee9176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#discussion_r2479671458
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socketio/default.nix b/pkgs/development/python-modules/python-socketio/default.nix
> @@ -21,19 +21,21 @@
>    pytest7CheckHook,
>    simple-websocket,
>    uvicorn,
> +  redis,
> +  valkey,

The package uses some asynchronous tests, and these will not run without a suitable framework.

The test coverage is limited because of this:
> : async def functions are not natively supported and have been skipped.
> ========== 358 passed, 267 skipped, 269 warnings in 60.19s (0:01:00) ===========

If you add the plugin, the test coverage improves:
> ================== 625 passed, 5 warnings in 60.75s (0:01:00) ==================

```suggestion
  pytest_asyncio,
```
