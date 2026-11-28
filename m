From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Sat, 28 Nov 2026 07:28:55 +0000
Message-ID: <562711.rc4726025282@nixpkgs.nixlore.dev>
In-Reply-To: <562711.rc4715982960@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev> <562711.rc4715982960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#discussion_r4726025282
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhythia/package.nix b/pkgs/by-name/rh/rhythia/package.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://wiki.rhythia.net/";
> +    description = "Aim-based rhythm game client built in Godot 4";
> +    license = lib.licenses.agpl3Only;
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"

You should still use lib.platforms as a manual list has the possibility of going out of sync with platforms supported by nixpkgs (as is the case with the dropping of x86_64_darwin).

even if the three platforms you're supporting is fine, it's a better practice to use the lib.platforms thing :)
