From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix the build against `boost-1.89`
Date: Sun, 08 Feb 2026 03:09:16 +0000
Message-ID: <487541.rc2778428595@nixpkgs.nixlore.dev>
In-Reply-To: <487541.rc2772585768@nixpkgs.nixlore.dev>
References: <487541@nixpkgs.nixlore.dev> <487541.rc2772585768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487541#discussion_r2778428595
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/boost-1.89.patch b/pkgs/development/tools/language-servers/nixd/boost-1.89.patch
> @@ -0,0 +1,16 @@
> [...]
> +     return TU ? getAST(*TU) : nullptr;
> +   }
> +
> +-  // Default constructor is broken in Boost 1.87:
> +-  // https://github.com/boostorg/asio/commit/30b5974ed34bfa321d268b3135ffaffcb261461a
> +-  boost::asio::thread_pool Pool{
> +-      static_cast<size_t>(boost::asio::detail::default_thread_pool_size())};
> ++  boost::asio::thread_pool Pool{};

Sorry, my previous question was too brief and caused a misunderstanding. As the maintainer of `nixd`, the reason I asked that was:

- In the `nixd` upstream repository, we currently have no plans to upgrade the `boost` version, so I didn't realize at the time why this patch was suddenly needed.
- I didn't know before that the `staging` branch of `nixpkgs` is undergoing a `boost-1.89` upgrade, so I didn't realize this fix is urgently needed for the Nixpkgs build.

Now that it's clear this is to adapt to the Nixpkgs global environment upgrade, I fully support merging the patch in Nixpkgs first. Also, thank you very much for submitting the PR upstream; I will handle the upstream merge as soon as possible.

In addition, I suggest pausing the merger of the Nixpkgs patch for now, because looking at the upstream PR (https://github.com/nix-community/nixd/pull/783), many tests in the CI have not passed. I think it would be better to merge after this issue is resolved, at which point we can also directly use the upstream patch link.
