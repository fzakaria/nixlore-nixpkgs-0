From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 27 Aug 2026 15:15:54 +0000
Message-ID: <556957.rc3873112941@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.b9f2f1ad9f48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r3873112941
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  mesonFlags = [
> +    "-Dgnome_shell_version=${lib.versions.majorMinor gnome-shell.version}"
> +  ];
> +
> +  postInstall = ''
> +    rm $out/share/themes/*/COPYING
> +  '';

Not a fan of this. We should be distributing copies of the licenses already (but are not), I don't think we should be _adding_ code that brings us _further_ out of compliance.
