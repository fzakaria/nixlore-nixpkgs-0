From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix darwin build
Date: Fri, 30 Jan 2026 02:24:53 +0000
Message-ID: <485174.rc2744341711@nixpkgs.nixlore.dev>
In-Reply-To: <485174.rc2744182104@nixpkgs.nixlore.dev>
References: <485174@nixpkgs.nixlore.dev> <485174.rc2744182104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485174#discussion_r2744341711
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -339,6 +339,7 @@ stdenv.mkDerivation {
>          inherit (builtins) storeDir;
>        }
>      }
> +    patch -p1 -d swift -i ${./patches/swift-Frontend-Fix-a-small-unique_ptr-array-access.patch}

Yeah, I think this is consistent with what's there. All the existing patches are relative to the sub-repos (swift in this case), and applied this way.
