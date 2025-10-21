From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Tue, 21 Oct 2025 18:50:28 +0000
Message-ID: <452102.rc2449378259@nixpkgs.nixlore.dev>
In-Reply-To: <452102.rc2430850941@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.rc2430850941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r2449378259
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -290,7 +290,7 @@ buildPythonPackage {
>    ++ optional-dependencies.api
>    ++ optional-dependencies.similarity;
>  
> -  pytestFlagsArray = [
> +  enabledTestPaths = [
>      "test/python/*"

Current `enabledTestPaths` specification seems okay for me.

To make it more precise, we could consider `-o` or `--override-ini` and set the pytest configuration `python_files` to control the file-matching glob pattern). For this, I would recommand `__structuredAttrs = true` in case we would like to add more patterns into `python_files` in the future.


```nix
{
  pytestFlags = [
    "-opython_files=test*.py"
  ];

  enabledTestPaths = [
    "test/python"
  ];
}
```
