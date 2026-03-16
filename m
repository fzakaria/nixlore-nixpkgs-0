From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Mon, 16 Mar 2026 07:53:19 +0000
Message-ID: <500215.rc2938703339@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938273012@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r2938703339
X-GitHub-Login: Amronos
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

From my understanding, this is due to https://github.com/NixOS/nixpkgs/issues/475479.
