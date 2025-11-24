From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.elisa: Allow building without libVLC
Date: Mon, 24 Nov 2025 13:35:30 +0000
Message-ID: <462799.rc2556318125@nixpkgs.nixlore.dev>
In-Reply-To: <462799.patch.8dbe11b490ec@nixpkgs.nixlore.dev>
References: <462799@nixpkgs.nixlore.dev> <462799.patch.8dbe11b490ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462799#discussion_r2556318125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/elisa/default.nix b/pkgs/kde/gear/elisa/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  mkKdeDerivation {
>    pname = "elisa";
>  
> -  extraBuildInputs = [
> -    qtmultimedia
> -    libvlc
> -  ];
> +  extraBuildInputs = [ qtmultimedia ] ++ (lib.optional withVLC libvlc);

```suggestion
  extraBuildInputs = [ qtmultimedia ]
  ++ lib.optional withVLC libvlc;
```
