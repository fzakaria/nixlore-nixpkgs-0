From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Tue, 13 Oct 2026 06:32:26 +0000
Message-ID: <571580.rc4255440649@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4251896574@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4251896574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4255440649
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
> @@ -632,11 +637,20 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      shellPath = "/bin/git-shell";
> +    defaultSystemConfig =
> +      if osxkeychainSupport then "${finalAttrs.finalPackage}/etc/gitconfig" else null;

yes, actually I found a cleaner way with `[include]`
