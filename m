From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zbar: fix and rename from python3Packages.python-zbar
Date: Sat, 08 Aug 2026 18:44:25 +0000
Message-ID: <550350.rc3741346528@nixpkgs.nixlore.dev>
In-Reply-To: <550350.rc3741268586@nixpkgs.nixlore.dev>
References: <550350@nixpkgs.nixlore.dev> <550350.rc3741268586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550350#discussion_r3741346528
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22643,6 +22633,10 @@ self: super: with self; {
>  
>    zarr = callPackage ../development/python-modules/zarr { };
>  
> +  zbar = callPackage ../development/python-modules/zbar {
> +    libzbar = pkgs.zbar;

Same as above, we just get a infinite recursion instead

```
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered
```
