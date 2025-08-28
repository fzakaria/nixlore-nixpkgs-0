From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Thu, 28 Aug 2025 16:58:45 +0000
Message-ID: <427615.rc2308004977@nixpkgs.nixlore.dev>
In-Reply-To: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2308004977
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pname = "dict-gcide";
> +  name = pname;
> +  dbName = pname;
> +
> +  sourceRoot = "./${pname}";
> +  srcs = [
> +    (fetchurl {
> +      url = "https://deb.debian.org/debian/pool/main/d/${pname}/${pname}_${_debver}.tar.xz";

```suggestion
      url = "https://deb.debian.org/debian/pool/main/d/dict-gcide/dict-gcide_${_debver}.tar.xz";
```
Otherwise overriding `pname` will result to invalid url.
