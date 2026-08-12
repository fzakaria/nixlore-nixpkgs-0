From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Wed, 12 Aug 2026 10:03:29 +0000
Message-ID: <548582.rc3765423385@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3765383447@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3765383447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3765423385
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -32,9 +32,9 @@ let
>      "overflow_check_longlong"
>    ];
>  in
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "cython";
> -  version = "0.29.37.1";
> +  version = "0.29.37";

Ah, I get it now. That change fixes the

```
Executing pythonMetadataCheckPhase
The 'cython' derivation has version '0.29.37.1' but .dist-info/METADATA specifies version '0.29.37'.
```

error. The `.1` cython upstream release is "broken" because it bumpted the version but didn't udpate that file. That should really be in the commit message.
