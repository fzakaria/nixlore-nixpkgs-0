From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dashscope: 1.25.9 -> 1.26.6
Date: Sat, 08 Aug 2026 04:14:39 +0000
Message-ID: <550380.rc3739939359@nixpkgs.nixlore.dev>
In-Reply-To: <550380.patch.012818e23cc8@nixpkgs.nixlore.dev>
References: <550380@nixpkgs.nixlore.dev> <550380.patch.012818e23cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550380#discussion_r3739939359
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dashscope/default.nix b/pkgs/development/python-modules/dashscope/default.nix
> @@ -46,6 +58,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    pytest-asyncio
> +    pydantic
> +    tenacity
> +    # Not listed in requirements-test.txt
> +    pyyaml

I think pyyaml should be dependencies (not listed in `requirements.txt` either though)
https://github.com/dashscope/dashscope-sdk-python/blob/b485f65332c652a3d462746e9e3e237cafb91efa/dashscope/cli/agentic_rl.py#L15
https://github.com/dashscope/dashscope-sdk-python/blob/b485f65332c652a3d462746e9e3e237cafb91efa/dashscope/cli/__init__.py#L306

which is why I get

```console
$ ./result/bin/dashscope --help
Warning: Failed to register rl command: No module named 'yaml'

 Usage: dashscope [OPTIONS] COMMAND [ARGS]...

 DashScope command line tools.
```
