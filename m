From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: added pkgconfig
Date: Thu, 16 Oct 2025 16:35:32 +0000
Message-ID: <452456.rc2436675555@nixpkgs.nixlore.dev>
In-Reply-To: <452456.patch.cf387b1aed88@nixpkgs.nixlore.dev>
References: <452456@nixpkgs.nixlore.dev> <452456.patch.cf387b1aed88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452456#discussion_r2436675555
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
> @@ -17,18 +18,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [ openssl ];
>  
>    strictDeps = true;
>  
> +  pkgconfigItems = [
> +    (makePkgconfigItem rec {
> +      name = "httplib";
> +      version = finalAttrs.version;

```suggestion
      inherit (finalAttrs) version;
```
