From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:29:52 +0000
Message-ID: <495625.rc2869906922@nixpkgs.nixlore.dev>
In-Reply-To: <495625.patch.a0f0e1fc70de@nixpkgs.nixlore.dev>
References: <495625@nixpkgs.nixlore.dev> <495625.patch.a0f0e1fc70de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625#discussion_r2869906922
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  meta = with lib; {
> +    description = "A worldbuilding application";
> +    longDescription = ''
> +      Chronicler is an application for worldbuilding, allowing you to create
> +      and manage complex fictional worlds.
> +    '';
> +    homepage = "https://chronicler.pro/";
> +    license = licenses.free; # free software, exact license unknown

This software uses the `PolyForm Shield License 1.0.0`, see [the project repository](https://github.com/mak-kirkland/chronicler?tab=License-1-ov-file).

However this license does not exists in nixpkgs, and thus as to be added within `lib/licenses`. You can add the following:
```nix
    polyFormShield = {
      fullName = "PolyForm Shield License 1.0.0";
      url = "https://polyformproject.org/wp-content/uploads/2020/06/PolyForm-Shield-1.0.0.txt";
      free = false;
    };
```
