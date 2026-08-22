From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_replaceVarsWith:_make_pname=E2=89=88name?=
Date: Sat, 22 Aug 2026 22:24:54 +0000
Message-ID: <554845.rc3837159583@nixpkgs.nixlore.dev>
In-Reply-To: <554845.patch.6a03c49d25b2@nixpkgs.nixlore.dev>
References: <554845@nixpkgs.nixlore.dev> <554845.patch.6a03c49d25b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554845#discussion_r3837159583
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
> @@ -122,8 +122,7 @@ in
>  
>  stdenvNoCC.mkDerivation (
>    {
> -    name =
> -      if (attrs ? pname && attrs ? version) then "${attrs.pname}-${attrs.version}" else baseNameOf src;
> +    name = if attrs ? pname then attrs.pname else baseNameOf src;

```suggestion
    name = attrs.pname or (baseNameOf src);
```
will work too, I think


Sadly, not knowledgeable enough to comment on the change itself
