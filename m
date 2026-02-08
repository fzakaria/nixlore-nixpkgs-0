From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix the build against `boost-1.89`
Date: Sun, 08 Feb 2026 03:26:22 +0000
Message-ID: <487541.rc2778442902@nixpkgs.nixlore.dev>
In-Reply-To: <487541.rc2772585768@nixpkgs.nixlore.dev>
References: <487541@nixpkgs.nixlore.dev> <487541.rc2772585768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487541#discussion_r2778442902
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

This looks like a bug in boost 1.87.0. Have you tested whether nixd can pass all unit tests with boost 1.89.0? Or do we need to update the nixpkgs version in the nixd repo?
