From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sun, 08 Feb 2026 10:14:19 +0000
Message-ID: <487045.rc2779078168@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.d7c0d171e0db@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.d7c0d171e0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2779078168
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/patches/inject_assets_shims.diff b/pkgs/by-name/mi/millennium/patches/inject_assets_shims.diff
> @@ -0,0 +1,22 @@
> [...]
> +--- a/src/sys/env.cc
> ++++ b/src/sys/env.cc
> +@@ -158,6 +158,8 @@ void SetupEnvironmentVariables()
> + #else
> + #ifdef _WIN32
> +     const auto shimsPath = SystemIO::GetInstallPath().string() + "/ext/data/shims";
> ++#elif DISTRO_NIX
> ++    const auto shimsPath = NIX_SHIMS;

No, no, no, no, no. Any time you add `NIX_FOO`, you're very likely moving in the wrong direction. CMake already exposes the install prefix, and it should just be used unconditionally in Linux builds (and probably also Mac, but whatever), as a C define.
