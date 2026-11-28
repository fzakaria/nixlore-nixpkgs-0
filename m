From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sat, 28 Nov 2026 05:20:00 +0000
Message-ID: <581037.rc4725648220@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724397771@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724397771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4725648220
X-GitHub-Login: RoGreat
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

It's also possible to use `unrar-free` here: https://github.com/RoGreat/nur-packages/blob/dc57b6f9b3fb2ff7e1f6f07d424d93900901ac58/pkgs/stable/nomm/package.nix#L55-L58

Also there's another file that uses this: `src/nomm/core/archive_manager.py`
