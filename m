From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 01:20:01 +0000
Message-ID: <446807.rc2404228997@nixpkgs.nixlore.dev>
In-Reply-To: <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.patch.e9bd3931c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404228997
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitti3/package.nix b/pkgs/by-name/ki/kitti3/package.nix
> @@ -24,11 +22,11 @@ buildPythonApplication {
>      ./kitti3-fix-build-system.patch
>    ];
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```
