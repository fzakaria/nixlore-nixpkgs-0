From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhythia: init at 0.2.0
Date: Fri, 27 Nov 2026 21:52:33 +0000
Message-ID: <562711.rc4723894024@nixpkgs.nixlore.dev>
In-Reply-To: <562711.rc4715982960@nixpkgs.nixlore.dev>
References: <562711@nixpkgs.nixlore.dev> <562711.rc4715982960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562711#discussion_r4723894024
X-GitHub-Login: imnotpoz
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

I've heard other maintainers say that if it works on specific platform, to only enable it on those, so that people on other platforms won't need to wait an arbitrary amount of time for it to fail, but rather will just get the failure at eval time

and I agree with that, rhythia only recently started supporting `aarch64-linux` and aside from that only supports officially `x86_64-linux` and `aarch64-darwin` - if that changes, either way someone will need to test the package on that new platform, to ensure we're not shipping broken software without marking it as such
