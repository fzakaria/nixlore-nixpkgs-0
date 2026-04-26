From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] darwin.sourceRelease: 14.4/15.4/15.6 -> 26.3
Date: Sun, 26 Apr 2026 03:42:54 +0000
Message-ID: <511211.rc3142937577@nixpkgs.nixlore.dev>
In-Reply-To: <511211.rc3142806386@nixpkgs.nixlore.dev>
References: <511211@nixpkgs.nixlore.dev> <511211.rc3142806386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511211#discussion_r3142937577
X-GitHub-Login: reckenrode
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

It should. I don’t have access to macOS 14 and 15, but I tested by always disabling it. The following (based on [`cp_test.sh`][1]) always succeeds with it disabled (and so does GNU coreutils). The contents of `file` are changed from `foo` to `bar`. On macOS 26 (with it enabled), it fails with `Permission denied` because `cp` is not allowed to write outside of its destination path.

```shell
$ echo "bar" > file
$ mkdir dir dst dst/dir
$ echo "foo" > dir/file
$ ln -s ../../file dst/dir/file
$ cp -r dir dst
```

[1]: https://github.com/apple-oss-distributions/file_cmds/blob/659a8a301e2acf0343f8b8673a154a2ca4d07084/cp/tests/cp_test.sh#L575-L584
