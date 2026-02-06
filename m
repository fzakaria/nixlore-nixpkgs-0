From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Fri, 06 Feb 2026 01:48:31 +0000
Message-ID: <485821.rc2771873649@nixpkgs.nixlore.dev>
In-Reply-To: <485821.rc2771868877@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev> <485821.rc2771868877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#discussion_r2771873649
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
> @@ -117,6 +91,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optionals enablePython [
>      "PYTHON=${python3.pythonOnBuildForHost.interpreter}"
>      "PYTHONLIBDIR=$(py)/${python3.sitePackages}"
> +    "PYCEXT=.${python3.implementation}-${

I could have sworn there was a way to just get the python shared library extension but no amount of dorking around in `nix repl` could discover what that was...
