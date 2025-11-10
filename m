From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 258.1 -> 258.2
Date: Mon, 10 Nov 2025 17:23:31 +0000
Message-ID: <459973.rc2511377234@nixpkgs.nixlore.dev>
In-Reply-To: <459973.rc2507624153@nixpkgs.nixlore.dev>
References: <459973@nixpkgs.nixlore.dev> <459973.rc2507624153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459973#discussion_r2511377234
X-GitHub-Login: flokli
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

Yes, this looks alright, thanks for the highlight! We only care about all paths pointing to `"@defaultPathNormal@`, which this patch still accomplishes.
