From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 09:58:05 +0000
Message-ID: <470684.rc2618740317@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2618487614@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2618487614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618740317
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rtl-wmbus";
> +  version = "d2be82c";
> +
> +  # fetchFromGitHub does not support leaveDotGit

Sorry, you are right. Do not know why I had issues with fetchFromGitHub during testing.

Actually we are fetching the tag `d2be82c` and need to collect the full `COMMIT_HASH` to include in version information in the binary. While we could avoid using the tag here and simply specify the full commit hash, the Makefile clearly wants to use the tag.
