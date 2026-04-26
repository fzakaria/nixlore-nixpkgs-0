From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 01:02:27 +0000
Message-ID: <511211.rc3142806386@nixpkgs.nixlore.dev>
In-Reply-To: <511211.patch.c9d502a8cb46@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.patch.c9d502a8cb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142806386
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch b/pkgs/os-specific/darwin/by-name/fi/file_cmds/patches/0001-Conditionalize-O_RESOLVE_BENEATH-usage.patch
> @@ -0,0 +1,28 @@
> [...]
> +index b1cac37..8ed535a 100644
> +--- a/cp/cp.c
> ++++ b/cp/cp.c
> +@@ -331,6 +331,11 @@ copy(char *argv[], enum op type, int fts_options, struct stat *root_stat)
> + 	mode_t mask, mode;
> + 	bool beneath = Rflag && type != FILE_TO_FILE;
> +
> ++	/* `O_RESOLVE_BENEATH` is only supported on macOS 26 or newer */

Just checking: Does this match the behaviour the command had before they made this change?
