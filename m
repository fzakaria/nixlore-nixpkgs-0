From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prideflag: init at 0-unstable-2022-08-10
Date: Fri, 25 Sep 2026 12:15:56 +0000
Message-ID: <566770.rc4104379060@nixpkgs.nixlore.dev>
In-Reply-To: <566770.r5317409333@nixpkgs.nixlore.dev>
References: <566770@nixpkgs.nixlore.dev> <566770.r5317409333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566770#discussion_r4104379060
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prideflags/fix_path.patch b/pkgs/by-name/pr/prideflags/fix_path.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/Makefile
> +@@ -8,7 +8,8 @@ prideflag: main.cpp
> + 	$(CXX) main.cpp -o prideflag -std=c++11 -lstdc++ -Wpedantic -Wall -Wextra -Werror -O3
> + 
> + install: prideflag
> +-	sudo install -D -m 777 prideflag /usr/local/bin/
> ++	mkdir -p "${out}/bin" 
> ++	cp prideflag "${out}/bin"

instead of `cp` use the `install` command, keep the flags and just update the path (do keep `mkdir` though it won't work without it)
