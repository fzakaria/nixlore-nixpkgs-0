From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sun, 29 Nov 2026 09:33:46 +0000
Message-ID: <581037.rc4730840440@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724397771@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724397771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4730840440
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/nomm/core/tools.py \
> +    --replace-fail 'release_bites_path = "/app/bin/release_bites.yaml"' \
> +    'release_bites_path = "${placeholder "out"}/bin/release_bites.yaml"'
> +    substituteInPlace src/nomm/gui/dashboard.py \
> +    --replace-fail 'rarfile.UNRAR_TOOL = "/app/bin/unrar"' \
> +    'rarfile.UNRAR_TOOL = "${unrar}/bin/unrar"'

I updated to use unrar-free.
