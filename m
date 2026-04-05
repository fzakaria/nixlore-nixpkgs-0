From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Sun, 05 Apr 2026 19:37:14 +0000
Message-ID: <506952.rc3037265940@nixpkgs.nixlore.dev>
In-Reply-To: <506952.rc3037156856@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev> <506952.rc3037156856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#discussion_r3037265940
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -99,6 +99,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    patches = [ ];
>  
> +  postPatch = ''

I don't think it is needed like I said. The package upstream changed it's format and when we merged it the previous committer thought we should keep to the old convention as much as possible.

However myself and another maintainer of llama-cpp thought that this is pointless.

If we are going to strip the files why don't we go further and remove other unused assets? It's just a messy method with no gain except the potential to go wrong and remove useful files imo.

I'm happy to discuss this but like I said, I believe this to be not only pointless but dangerous.
