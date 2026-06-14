From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloody-mouse-fix: init at 1.1
Date: Sun, 14 Jun 2026 14:51:20 +0000
Message-ID: <531667.rc3409718296@nixpkgs.nixlore.dev>
In-Reply-To: <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
References: <531667@nixpkgs.nixlore.dev> <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531667#discussion_r3409718296
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloody-mouse-fix/package.nix b/pkgs/by-name/bl/bloody-mouse-fix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Fix automatically Linux mouse movement issue due to multi event file";
> +    homepage = "https://github.com/ItsBenyaamin/linux_mouse_fix";
> +    license = licenses.mit;
> +    maintainers = with lib.maintainers; [ yafizrug ];
> +    platforms = platforms.linux;
> +  };


`with` before attrsets (especially `with lib;`, _especially_ file-wide ones, _**especially**_ multiple ones) has been abused to death in the past and is now frowned upon[^1]. Just prepend `lib.` where necessary

[^1]: `with` before small scopes, like lists, is fine

```suggestion
  meta = {
    description = "Fix automatically Linux mouse movement issue due to multi event file";
    homepage = "https://github.com/ItsBenyaamin/linux_mouse_fix";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ yafizrug ];
    platforms = lib.platforms.linux;
  };
```
