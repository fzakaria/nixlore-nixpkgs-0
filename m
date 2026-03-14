From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmscon: 9.3.1 -> 9.3.2, nixos/kmscon: run agetty under kmscon
Date: Sat, 14 Mar 2026 02:41:10 +0000
Message-ID: <489469.rc2934539059@nixpkgs.nixlore.dev>
In-Reply-To: <489469.patch.b81e9cfd597e@nixpkgs.nixlore.dev>
References: <489469@nixpkgs.nixlore.dev> <489469.patch.b81e9cfd597e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489469#discussion_r2934539059
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -78,6 +80,13 @@ stdenv.mkDerivation (finalAttrs: {
>      done
>    '';
>  
> +  postFixup = ''
> +    substituteInPlace $out/bin/kmscon \
> +      --replace-fail "awk" "${gawk}/bin/awk"
> +    substituteInPlace $out/bin/kmscon-launch-gui \
> +      --replace-fail "inotifywait" "${inotify-tools}/bin/inotifywait"

```suggestion
      --replace-fail "inotifywait" "${lib.getExe' inotify-tools "inotifywait"}"
```
