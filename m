From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helium: init at 0.4.6.1
Date: Sat, 20 Sep 2025 10:21:35 +0000
Message-ID: <444577.rc2365575098@nixpkgs.nixlore.dev>
In-Reply-To: <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev> <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577#discussion_r2365575098
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Private, fast, and honest web browser based on Chromium";
> +    homepage = "https://helium.computer/";
> +    license = lib.licenses.gpl3;

`licenses.gpl3` with no suffix is now deprecated (the Nix value, not the license itself), you must choose between `gpl3Only` and `gpl3Plus`. given the source never mentions `GPL3+` or `GPL-3.0-or-later` or similar wordings, the default value is `gpl3Only`
```suggestion
    license = lib.licenses.gpl3Only;
```
same applies to `licenses.gpl2*`, `licenses.agpl*` and `licenses.lgpl*`
