From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 16:38:09 +0000
Message-ID: <440684.rc2327888999@nixpkgs.nixlore.dev>
In-Reply-To: <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2327888999
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~ser/ostui";
> +    description = "A terminal client for *sonic music servers, inspired by ncmpcpp and musickube";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux ++ platforms.darwin;
> +    mainProgram = "ostui";
> +    maintainers = [ maintainers.m0streng0 ];
> +  };

`with` before attrsets (and especially `with lib`) were abused to death, and such usage is now not desirable. before lists (like in `meta.maintainers`) it's completely fine
```suggestion
  meta = {
    homepage = "https://git.sr.ht/~ser/ostui";
    description = "Terminal client for *sonic music servers, inspired by ncmpcpp and musickube";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    mainProgram = "ostui";
    maintainers = [ lib.maintainers.m0streng0 ];
  };
```
also no articles at the start of `meta.description`, and the license is actually gpl3Only: https://git.sr.ht/~ser/ostui/tree/73e909c18f477c1f8c927f13dbeb06311e99531f/item/gui_handlers.go#L2
