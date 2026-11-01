From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:06:45 +0000
Message-ID: <581583.rc4437145630@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4436763689@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4436763689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4437145630
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -41,8 +41,6 @@ rustPlatform.buildRustPackage {
>    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
>  
>    meta = {
> -    # last successful hydra build on darwin was in 2024
> -    broken = stdenv.hostPlatform.isDarwin;

Also broken as part of 7757ec195adf.
