From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 258.1 -> 258.2
Date: Sun, 09 Nov 2025 06:03:51 +0000
Message-ID: <459973.rc2507624153@nixpkgs.nixlore.dev>
In-Reply-To: <459973.patch.32220aae456b@nixpkgs.nixlore.dev>
References: <459973@nixpkgs.nixlore.dev> <459973.patch.32220aae456b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459973#discussion_r2507624153
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> @@ -6,24 +6,26 @@ Subject: [PATCH] path-util.h: add placeholder for DEFAULT_PATH_NORMAL
> [...]
> ++#define DEFAULT_PATH_WITH_FULL_SBIN "@defaultPathNormal@"
> ++#define DEFAULT_PATH_WITH_LOCAL_SBIN DEFAULT_PATH_WITH_FULL_SBIN
> ++#define DEFAULT_PATH_WITHOUT_SBIN DEFAULT_PATH_WITH_FULL_SBIN
>   
> --#define DEFAULT_PATH_COMPAT PATH_SPLIT_BIN("/usr/local/") ":" PATH_SPLIT_BIN("/usr/") ":" PATH_SPLIT_BIN("/")
> -+#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_SBIN
> +-#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN ":" PATH_SPLIT_BIN("/")
> ++#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN

@flokli The logic around these changed a little bit in https://github.com/systemd/systemd/commit/76a686b6482e7f743b0fca1938f32ac84714fbb9, can you make sure I've understood the patch correctly?
