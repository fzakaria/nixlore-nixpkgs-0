From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] languagetool: use minimal jre
Date: Sat, 31 Jan 2026 00:19:36 +0000
Message-ID: <483238.rc2748548547@nixpkgs.nixlore.dev>
In-Reply-To: <483238.patch.af661e1be5bb@nixpkgs.nixlore.dev>
References: <483238@nixpkgs.nixlore.dev> <483238.patch.af661e1be5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483238#discussion_r2748548547
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -70,8 +68,15 @@ in
> [...]
>  
> -  config = lib.mkIf cfg.enable {
> +  imports = [
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "languagetool"
> +      "jrePackage"
> +    ] "The jre is now always taken from the packages jre attribute.")

```suggestion
    ] "The jre is now always taken from the package's jre attribute.")
```
