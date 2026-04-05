From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Sun, 05 Apr 2026 20:01:10 +0000
Message-ID: <506952.rc3037290352@nixpkgs.nixlore.dev>
In-Reply-To: <506952.rc3037156856@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev> <506952.rc3037156856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#discussion_r3037290352
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -99,6 +99,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    patches = [ ];
>  
> +  postPatch = ''

> Please add a comment

There is already a comment, though?

> I don't think it is needed like I said.

The intent is to remove precompiled packaged files that we build from source. Without removing them, it's easy for something to diverge and then the drv is not building from source everything that might be expected to be. The files missing becomes pretty obvious, that they are not generated from source less so.

What other unused, precompiled assets exist in the src that are rebuilt?

Of course I defer to pkg maintainers.

However, ultimately I think the change should really be upstream…but that takes some more effort as it requires larger changes to the build and release process there.
