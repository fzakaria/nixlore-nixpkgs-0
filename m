From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix updatectl <-> systemd-updated communication
Date: Fri, 23 Oct 2026 09:32:15 +0000
Message-ID: <563894.rc4358113226@nixpkgs.nixlore.dev>
In-Reply-To: <563894.patch.1c2970c1926d@nixpkgs.nixlore.dev>
References: <563894@nixpkgs.nixlore.dev> <563894.patch.1c2970c1926d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563894#discussion_r4358113226
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -237,6 +238,15 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0003-add-rootprefix-to-lookup-dir-paths.patch
>      ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
>      ./0005-core-don-t-taint-on-unmerged-usr.patch
> +

```suggestion

    # [PATCH] sysupdate: Emit READY=1 status when installing
    #
    # `READY=1` is already correctly emitted when acquiring an update, but was
    # forgotten to be emitted when subsequently installing that update.
    #
    # That meant that the state tracking code in `sysupdated` and hence
    # `updatectl` could not properly report the progress of the install
    # operation, and hence printed “Already up-to-date” after a successful
    # update installation, rather than “Done”.
```
