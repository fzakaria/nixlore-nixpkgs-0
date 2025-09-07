From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 17:08:17 +0000
Message-ID: <440273.rc2328768134@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2328628276@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2328628276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328768134
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -258,7 +258,7 @@ stdenv.mkDerivation (
>      pname = "lldb-manpages";
>  
>      buildPhase = lib.optionalString (lib.versionOlder release_version "15") ''
> -      make ${if (lib.versionOlder release_version "12") then "docs-man" else "docs-lldb-man"}

Right, good catch. I ran into a few of these which is what caused the split commit to be created, but apparently failed to move them all back.
