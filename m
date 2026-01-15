From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nibabel: cleanup, fix on darwin
Date: Thu, 15 Jan 2026 09:08:42 +0000
Message-ID: <480291.rc2693548746@nixpkgs.nixlore.dev>
In-Reply-To: <480291.patch.bca3dcb30cfa@nixpkgs.nixlore.dev>
References: <480291@nixpkgs.nixlore.dev> <480291.patch.bca3dcb30cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480291#discussion_r2693548746
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
> @@ -53,19 +61,20 @@ buildPythonPackage (finalAttrs: {
>    ++ lib.optionals (pythonOlder "3.12") [ importlib-resources ]
>    ++ lib.optionals (pythonOlder "3.13") [ typing-extensions ];
>  
> -  optional-dependencies = rec {
> -    all = dicom ++ dicomfs ++ minc2 ++ spm ++ zstd;
> +  optional-dependencies = lib.fix (self: {

@GaetanLepage is this preferred way ?

```
[kirillvr@tsutenkaku:~/nixpkgs]$ rg 'optional-dependencies = lib.fix' | wc -l
15

[kirillvr@tsutenkaku:~/nixpkgs]$ rg 'optional-dependencies = \{' | wc -l
786
```

if possible link to prior discussions / docs
