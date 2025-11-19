From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnugrep, diffutils: fix cross on Darwin
Date: Wed, 19 Nov 2025 21:41:17 +0000
Message-ID: <462729.rc2543653996@nixpkgs.nixlore.dev>
In-Reply-To: <462729.rc2543087552@nixpkgs.nixlore.dev>
References: <462729@nixpkgs.nixlore.dev> <462729.rc2543087552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462729#discussion_r2543653996
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
> @@ -44,8 +44,13 @@ stdenv.mkDerivation rec {
>  
>    # Disable stack-related gnulib tests on x86_64-darwin because they have problems running under
>    # Rosetta 2: test-c-stack hangs, test-sigsegv-catch-stackoverflow and test-sigaction fail.
> +  # Disable all gnulib tests when building on Darwin due to test-nl_langinfo-mt failure

Has been reported upstream https://www.mail-archive.com/bug-gnulib@gnu.org/msg50806.html
