From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioopenssl: fix tests
Date: Tue, 31 Mar 2026 20:43:56 +0000
Message-ID: <505411.rc3018304246@nixpkgs.nixlore.dev>
In-Reply-To: <505411.patch.91481ecf4847@nixpkgs.nixlore.dev>
References: <505411@nixpkgs.nixlore.dev> <505411.patch.91481ecf4847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505411#discussion_r3018304246
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioopenssl/default.nix b/pkgs/development/python-modules/aioopenssl/default.nix
> @@ -34,6 +35,15 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  patches = [
> +    # compatibility with python3.14: set a asyncio event loop for the unit tetsts
> +    (fetchpatch {
> +      name = "fix-asyncio-event-loop";

```suggestion
      name = "fix-asyncio-event-loop.patch";
```
