From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Sun, 05 Apr 2026 17:52:50 +0000
Message-ID: <506952.rc3037156856@nixpkgs.nixlore.dev>
In-Reply-To: <506952.patch.390305dec967@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev> <506952.patch.390305dec967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#discussion_r3037156856
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -99,6 +99,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    patches = [ ];
>  
> +  postPatch = ''

Please add a comment why this is needed so that it won't get removed again in the future.
e.g. something like: "remove pre-compiled assets to ensure they are built from source"
