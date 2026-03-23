From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Mon, 23 Mar 2026 20:06:22 +0000
Message-ID: <501771.rc2977307911@nixpkgs.nixlore.dev>
In-Reply-To: <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev> <501771.patch.c4586962a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#discussion_r2977307911
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/katana-usb-audio/default.nix b/pkgs/os-specific/linux/katana-usb-audio/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "katana-usb-audio";
> +  version = "unstable-2026-03-20";
> +
> +  src = fetchFromGitHub {
> +    owner = "mrworf";
> +    repo = pname;

The canonical style nowadays is to use literals in places like these, as there isn’t actually a dependency to the package name and it doesn’t break if that is overridden.

```suggestion
    repo = "katana-usb-audio";
```
