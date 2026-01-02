From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wifi-hotspot: fix build with gcc 15
Date: Fri, 02 Jan 2026 08:59:26 +0000
Message-ID: <476171.rc2657094030@nixpkgs.nixlore.dev>
In-Reply-To: <476171.patch.27f73850ce56@nixpkgs.nixlore.dev>
References: <476171@nixpkgs.nixlore.dev> <476171.patch.27f73850ce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476171#discussion_r2657094030
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wifi-hotspot/package.nix b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
> @@ -50,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    outputs = [ "out" ];
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/lakinduakash/linux-wifi-hotspot/commit/a3fce4b3ee9371eeb7b300fa7e9f291d93986db3.patch";

Either

```suggestion
    (fetchpatch {
      url = "https://github.com/lakinduakash/linux-wifi-hotspot/commit/a3fce4b3ee9371eeb7b300fa7e9f291d93986db3.patch";
```

Or


```suggestion
    (fetchpatch2 {
      url = "https://github.com/lakinduakash/linux-wifi-hotspot/commit/a3fce4b3ee9371eeb7b300fa7e9f291d93986db3.patch?full_index=1";
```
