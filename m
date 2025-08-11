From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyoprf: init at 0.7.1
Date: Mon, 11 Aug 2025 21:44:08 +0000
Message-ID: <432855.rc2268090281@nixpkgs.nixlore.dev>
In-Reply-To: <432855.patch.1631285382b4@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev> <432855.patch.1631285382b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855#discussion_r2268090281
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postPatch =
> +    let
> +      soext = stdenv.hostPlatform.extensions.sharedLibrary;
> +    in
> +    ''
> +      substituteInPlace ./pyoprf/__init__.py --replace-fail \
> +        "ctypes.util.find_library('oprf') or ctypes.util.find_library('liboprf')" "'${liboprf}/lib/liboprf${soext}'"

```suggestion
        "ctypes.util.find_library('oprf') or ctypes.util.find_library('liboprf')" "'${getLib liboprf}/lib/liboprf${soext}'"
```
