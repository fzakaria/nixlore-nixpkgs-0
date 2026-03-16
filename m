From: "solonovamax" <solonovamax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 05:41:04 +0000
Message-ID: <500215.rc2938273012@nixpkgs.nixlore.dev>
In-Reply-To: <500215.r3951402496@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.r3951402496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938273012
X-GitHub-Login: solonovamax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/0001-all-patches.patch b/pkgs/by-name/de/depthai-core/0001-all-patches.patch
> @@ -0,0 +1,525 @@
> [...]
> + }
> +
> +-template <typename FormatString, typename... Args>
> +-inline void critical(const FormatString& fmt, Args&&... args) {
> ++template <typename... Args>
> ++inline void critical(fmt::format_string<Args...> fmt, Args&&... args) {
> +     Logging::getInstance().logger.critical(fmt, std::forward<Args>(args)...);
> + }

you sure all this stuff is necessary? I mean, it wasn't for phodina, and that file hasn't changed at all. though I guess fmt 12 has released, but since it's header-only, maybe just override it for the 11.x version or upstream a PR to move to 12.x and pull the patch from the PR
