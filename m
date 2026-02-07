From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: fix the build against `boost-1.89`
Date: Sat, 07 Feb 2026 21:52:04 +0000
Message-ID: <487541.rc2778123119@nixpkgs.nixlore.dev>
In-Reply-To: <487541.rc2772585768@nixpkgs.nixlore.dev>
References: <487541@nixpkgs.nixlore.dev> <487541.rc2772585768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487541#discussion_r2778123119
X-GitHub-Login: trofi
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

I don't quite get the question/request. Here are my 2 interpretations:

Should I convert upstream bug report (which provides a patch) to an upstream PR? Given that we are removing the workaround for older `boost` I would expect upstream fix to be more forgiving to `boost-1.87`. Otherwise in case `1.87` is not a concern any more I did a PR as https://github.com/nix-community/nixd/pull/783 a minute ago.

Or I should just wait for upstream to process the original report? The bug is 2 months old without much progress. If such delay is expect I can wait and keep the workaround locally (or try to pin `nixd` in `nixpkgs` to older boost, or any other acceptable workaround to get my system building again).
