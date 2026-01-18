From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: switch to finalAttrs pattern #1
Date: Sun, 18 Jan 2026 19:59:31 +0000
Message-ID: <481410.rc2702684725@nixpkgs.nixlore.dev>
In-Reply-To: <481410.r3675736589@nixpkgs.nixlore.dev>
References: <481410@nixpkgs.nixlore.dev> <481410.r3675736589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481410#discussion_r2702684725
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>      xorg.xcbutilrenderutil
>    ];
>  
> -  libPath = lib.makeLibraryPath buildInputs;
> +  libPath = lib.makeLibraryPath finalAttrs.buildInputs;

The `buildInputs` attribute is referenced using `finalAttrs.buildInputs`, but `buildInputs` is defined in the same attribute set. This will cause an infinite recursion error because the attribute set is still being constructed when `buildInputs` is referenced. The correct approach is to define `libPath` after defining `buildInputs`, or compute it without using `finalAttrs.buildInputs`.
