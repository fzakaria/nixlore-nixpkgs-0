From: "Indra55" <Indra55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bezel: init at 1.0.0
Date: Mon, 19 Oct 2026 03:51:57 +0000
Message-ID: <572577.rc4310172375@nixpkgs.nixlore.dev>
In-Reply-To: <572577.rc4306881910@nixpkgs.nixlore.dev>
References: <572577@nixpkgs.nixlore.dev> <572577.rc4306881910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572577#discussion_r4310172375
X-GitHub-Login: Indra55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  cargoHash = "sha256-pClznWnPGJyP2j4Pn8M7dwtBgUXrA42GYvT54YSzXWE=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ udev ];
> +
> +  postPatch = ''
> +    substituteInPlace src/dispatcher.rs \
> +      --replace-fail '"sh"' '"${runtimeShell}"' \

Thanks, switched to lib.getExe' runtimeShellPackage "sh" in f4bdec6e to preserve upstream’s shell behavior.
