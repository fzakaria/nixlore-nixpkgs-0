From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitFull: fix cross compilation evaluate and build
Date: Sat, 16 Aug 2025 13:46:17 +0000
Message-ID: <432788.rc2280437712@nixpkgs.nixlore.dev>
In-Reply-To: <432788.patch.8d8d2550cf88@nixpkgs.nixlore.dev>
References: <432788@nixpkgs.nixlore.dev> <432788.patch.8d8d2550cf88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432788#discussion_r2280437712
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1202,9 +1202,9 @@ with pkgs;
>  
>    # The full-featured Git.
>    gitFull = git.override {
> -    svnSupport = true;
> +    svnSupport = stdenv.buildPlatform == stdenv.hostPlatform;
>      guiSupport = true;
> -    sendEmailSupport = true;
> +    sendEmailSupport = stdenv.buildPlatform == stdenv.hostPlatform;

BTW, I think the condition should be `stdenv.buildPlatform.canExecute stdenv.hostPlatform`, to handle some edge cases (i686 and x86_64?). See https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/cross-compilation.chapter.md#my-packages-testsuite-needs-to-run-host-platform-code-cross-testsuite-runs-host-code
