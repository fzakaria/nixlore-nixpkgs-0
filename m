From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenmath: 340-unstable-2025-05-05 -> 350
Date: Tue, 07 Apr 2026 20:24:40 +0000
Message-ID: <507546.rc3047673401@nixpkgs.nixlore.dev>
In-Reply-To: <507546.rc3047584938@nixpkgs.nixlore.dev>
References: <507546@nixpkgs.nixlore.dev> <507546.rc3047584938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507546#discussion_r3047673401
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
> @@ -23,14 +23,14 @@ stdenv.mkDerivation {
> [...]
>      ''
>        runHook preCheck
> -
> -      for testcase in selftest1 selftest2; do
> -        ${emulator} ./eigenmath "test/$testcase"
> -      done
> -
> +      echo -e "clear\nstatus\nexit" >> test/selftest

A hack to get the test stop. Without the "exit" command it will wait for user input, which in our build environment will stuck in an infinite loop printing the "?" prompts.
This just makes it on par with previous versions, where these three lines are present in the selftest files.
As I mentioned in the PR desc I'm not sure if this is the correct way to do tests. We do not really have a reliable way to detect failure here.
