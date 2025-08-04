From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: ensure kernel-doc.py and split-man.pl are executable for patchShebangs
Date: Mon, 04 Aug 2025 17:08:11 +0000
Message-ID: <430879.rc2252102737@nixpkgs.nixlore.dev>
In-Reply-To: <430879.patch.5b84c7501029@nixpkgs.nixlore.dev>
References: <430879@nixpkgs.nixlore.dev> <430879.patch.5b84c7501029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430879#discussion_r2252102737
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
> @@ -21,14 +21,17 @@ stdenv.mkDerivation {
> [...]
> +    let
> +      scripts = lib.escapeShellArgs [
> +        "scripts/kernel-doc.py"
> +        "scripts/split-man.pl"
> +      ];
> +    in
> +    ''
> +      chmod +x ${scripts}

Are you *sure* this is necessary? I'm pretty sure these files already have the execute bit:

```
$ nix build .#linuxPackages_latest.kernel.src
$ tar xvf result
$ ls -alh linux-6.16/scripts/{kernel-doc,split-man}*
lrwxrwxrwx 1 jeremy users  13 Jul 27 14:26 linux-6.16/scripts/kernel-doc -> kernel-doc.py
-rwxr-xr-x 1 jeremy users 74K Jul 27 14:26 linux-6.16/scripts/kernel-doc.pl
-rwxr-xr-x 1 jeremy users 11K Jul 27 14:26 linux-6.16/scripts/kernel-doc.py
-rwxr-xr-x 1 jeremy users 604 Jul 27 14:26 linux-6.16/scripts/split-man.pl
```

Linux 6.16 *did* break the build of `linux-manual`, but I find that that's fixed in https://github.com/NixOS/nixpkgs/commit/40d78d58e3f6e3ee382e97f67dbb893a29d5aa68, no need for this PR.
