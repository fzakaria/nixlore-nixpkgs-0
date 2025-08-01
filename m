From: "ExplorerRay" <ExplorerRay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer: run container meets unknown userid
Date: Fri, 01 Aug 2025 14:19:07 +0000
Message-ID: <429302.c3144753774@nixpkgs.nixlore.dev>
In-Reply-To: <429302@nixpkgs.nixlore.dev>
References: <429302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429302#issuecomment-3144753774
X-GitHub-Login: ExplorerRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding.

1. No, we actually use `lmod` to wrap the profile (revise the env var). The following is our modulefile.
```
#%Module1.0##################################################################
##
## Container version 1.0.0 modulefile
##

## Set the paths
set version 1.0.0
set prefix "/nix/var/nix/profiles/container"

## Initialize module commands
module-whatis "Sets up environment for container version $version"

## Set environment variables
prepend-path PATH $prefix/bin
prepend-path MANPATH $prefix/share/man
prepend-path PKG_CONFIG_PATH $prefix/lib/pkgconfig
prepend-path LD_LIBRARY_PATH $prefix/lib
```

2. No, we only use nix, the package manager, in Debian. Therefore, we are not sure what is SUID-ed apptainer.
