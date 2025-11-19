From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnugrep, diffutils: fix cross on Darwin
Date: Wed, 19 Nov 2025 18:15:28 +0000
Message-ID: <462729.rc2543087552@nixpkgs.nixlore.dev>
In-Reply-To: <462729.patch.3794fda5edc1@nixpkgs.nixlore.dev>
References: <462729@nixpkgs.nixlore.dev> <462729.patch.3794fda5edc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462729#discussion_r2543087552
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
> @@ -44,8 +44,13 @@ stdenv.mkDerivation rec {
>  
>    # Disable stack-related gnulib tests on x86_64-darwin because they have problems running under
>    # Rosetta 2: test-c-stack hangs, test-sigsegv-catch-stackoverflow and test-sigaction fail.
> +  # Disable all gnulib tests when building on Darwin due to test-nl_langinfo-mt failure

Out of curiosity, what does the failing test do?
Is it failing for some fundamental reason or could it be fixed?
