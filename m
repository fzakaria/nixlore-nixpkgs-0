From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:59:18 +0000
Message-ID: <480895.rc2746449774@nixpkgs.nixlore.dev>
In-Reply-To: <480895.rc2746323450@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.rc2746323450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746449774
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix b/pkgs/development/python-modules/pythondata-software-compiler_rt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pythondata-software-compiler_rt";
> +  version = "2025.12";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "litex-hub";
> +    repo = "pythondata-software-compiler_rt";

A very old compiler-rt version we don't package. We'd have to reconstruct the repo structure and put it into site-packages which sounds like we'd just end up repeating litex-hub's work. It's probably simpler to just use their implementation.
