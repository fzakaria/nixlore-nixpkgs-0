From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netbox: 4.6.8 -> 4.7.1
Date: Sun, 27 Sep 2026 07:33:17 +0000
Message-ID: <563496.rc4114499789@nixpkgs.nixlore.dev>
In-Reply-To: <563496.rc4112874058@nixpkgs.nixlore.dev>
References: <563496@nixpkgs.nixlore.dev> <563496.rc4112874058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563496#discussion_r4114499789
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-pgware/default.nix b/pkgs/development/python-modules/django-pgware/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  meta = {
> +    description = "Useful PostgreSQL-specific Django utiites";
> +    homepage = "https://github.com/Xof/django-pgware";
> +    changelog = "https://github.com/Xof/django-pgware/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    license = [
> +      lib.licenses.mit-modern
> +      lib.licenses.postgresql
> +    ];

Good catch! I started from a `nix-init` generated file, and it detected that the content of the LICENSE file was MIT-Modern-Variant, since the last two paragraph are identical, and then combined it with the `pyproject` metadata…

Fixed!
