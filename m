From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: ensure pexpect available for tests
Date: Sat, 15 Nov 2025 01:46:31 +0000
Message-ID: <461779.rc2529398748@nixpkgs.nixlore.dev>
In-Reply-To: <461779.rc2529373058@nixpkgs.nixlore.dev>
References: <461779@nixpkgs.nixlore.dev> <461779.rc2529373058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461779#discussion_r2529398748
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
> @@ -350,6 +352,7 @@ stdenv.mkDerivation (finalAttrs: {
>    checkTarget = "fish_run_tests";
>    preCheck = ''
>      export TERMINFO="${ncurses}/share/terminfo"
> +    export PATH=${testPython}/bin:$PATH

Done—removed the PATH export from preCheck
