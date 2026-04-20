From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Mon, 20 Apr 2026 14:01:38 +0000
Message-ID: <511467.rc3111214924@nixpkgs.nixlore.dev>
In-Reply-To: <511467.patch.734bac03ff7f@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev> <511467.patch.734bac03ff7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#discussion_r3111214924
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A rufus clone written in py and designed to work with linux";
> +    homepage = "https://github.com/Hog185/Lufus";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.Simon-Weij ];
> +    platforms = platforms.linux;
> +  };

Replace `with lib;` with a more common pattern
```suggestion
  meta = {
    description = "A rufus clone written in py and designed to work with linux";
    homepage = "https://github.com/Hog185/Lufus";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ Simon-Weij ];
    platforms = lib.platforms.linux;
  };
```
