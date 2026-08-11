From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Tue, 11 Aug 2026 17:53:29 +0000
Message-ID: <551111.rc3760412575@nixpkgs.nixlore.dev>
In-Reply-To: <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3760412575
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  meta = with lib; {
> +    description = "A patch for GIMP 3+ for Adobe Photoshop users";
> +    homepage = "https://github.com/Diolinux/PhotoGIMP";
> +    license = licenses.gpl3Plus;
> +    mainProgram = "photogimp";
> +    maintainers = with maintainers; [ Yonnix ];
> +    platforms = platforms.linux;
> +  };

```suggestion
  meta = {
    description = "A patch for GIMP 3+ for Adobe Photoshop users";
    homepage = "https://github.com/Diolinux/PhotoGIMP";
    license = lib.licenses.gpl3Plus;
    mainProgram = "photogimp";
    maintainers = with lib.maintainers; [ Yonnix ];
    platforms = lib.platforms.linux;
  };
```
We prefer not to use all of `lib` because we might get lots of stuff that we don't need.
