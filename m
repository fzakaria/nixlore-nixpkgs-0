From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.camlp5:_8.03.2_=E2=86=92_8.04.00?=
Date: Thu, 23 Oct 2025 13:14:15 +0000
Message-ID: <454641.rc2455097890@nixpkgs.nixlore.dev>
In-Reply-To: <454641.patch.e9fc04cf0f23@nixpkgs.nixlore.dev>
References: <454641@nixpkgs.nixlore.dev> <454641.patch.e9fc04cf0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454641#discussion_r2455097890
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2245,7 +2245,16 @@ let
>  
>          google-drive-ocamlfuse = callPackage ../applications/networking/google-drive-ocamlfuse { };
>  
> -        hol_light = callPackage ../applications/science/logic/hol_light { };
> +        hol_light = callPackage ../applications/science/logic/hol_light {
> +          camlp5 =
> +            if lib.versionAtLeast camlp5.version "8.04.00" then
> +              camlp5.overrideAttrs (_: {

no need to add `(_: { ... })` as mentioned here https://github.com/NixOS/nixpkgs/blob/88a0763bd35e97e3cef2bb4ce03860880b00a7aa/doc/using/overrides.chapter.md?plain=1#L79L83

```suggestion
              camlp5.overrideAttrs {
```
