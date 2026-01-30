From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:34:48 +0000
Message-ID: <480895.rc2746323450@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.6bc3ef2dcfef@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.6bc3ef2dcfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746323450
X-GitHub-Login: nim65s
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

It seems that this package is only a convoluted vendoring of llvm compiler-rt, and has no python code of its own:
https://github.com/litex-hub/pythondata-software-compiler_rt/blob/master/pythondata_software_compiler_rt/data/CMakeLists.txt seems to just be an old version of https://github.com/llvm/llvm-project/blob/main/compiler-rt/CMakeLists.txt

Therefore, I guess we can probably use a proper source instead
