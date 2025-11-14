From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadcn: unbreak
Date: Fri, 14 Nov 2025 03:24:19 +0000
Message-ID: <461091.rc2525626026@nixpkgs.nixlore.dev>
In-Reply-To: <461091.rc2524656695@nixpkgs.nixlore.dev>
References: <461091@nixpkgs.nixlore.dev> <461091.rc2524656695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461091#discussion_r2525626026
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
> @@ -55,6 +55,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      # cleanup
>      rm -r $out/lib/packages/{cli,shadcn/src}
>      find $out/lib/packages/shadcn -name '*.ts' -delete
> +    find $out/lib/node_modules -xtype l -delete

We can check the actual `find` behavior by setting `dontCheckForBrokenSymlinks` temporarily.
As far as I see, using only `-xtype l` is better for this purpose than using `-follow`.

```console
> nix build .#shadcn
> cd result

> find lib/node_modules -xtype l | wc -l
3

> find lib/node_modules -xtype l -follow | wc -l
2335
```

Extracted some descriptions from https://www.gnu.org/software/findutils/manual/html_mono/find.html

```
Test: -xtype c
This test behaves the same as ‘-type’ unless the file is a symbolic link. If the file is a symbolic link, the result is as follows (in the table below, ‘X’ should be understood to represent any letter except ‘l’):

‘‘-P -xtype l’’
True if the symbolic link is broken or has an infinite loop
```

```
‘-follow’
This option forms part of the “expression” and must be specified after the file names, but it is otherwise equivalent to ‘-L’. The ‘-follow’ option affects only those tests which appear after it on the command line. This option is deprecated. Where possible, you should use ‘-L’ instead.

The following differences in behaviour occur when the ‘-L’ option is used:

find follows symbolic links to directories when searching directory trees.
‘-lname’ and ‘-ilname’ always return false (unless they happen to match broken symbolic links).
‘-type’ reports the types of the files that symbolic links point to. This means that in combination with ‘-L’, ‘-type l’ will be true only for broken symbolic links. To check for symbolic links when ‘-L’ has been specified, use ‘-xtype l’.
Implies ‘-noleaf’ (see Directories).
If the ‘-L’ option or the ‘-H’ option is used, the file names used as arguments to ‘-newer’, ‘-anewer’, and ‘-cnewer’ are dereferenced and the timestamp from the pointed-to file is used instead (if possible – otherwise the timestamp from the symbolic link is used).
```
