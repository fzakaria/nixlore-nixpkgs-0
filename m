From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sun, 29 Nov 2026 09:34:19 +0000
Message-ID: <581037.rc4730842075@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724397994@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724397994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4730842075
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    --replace-fail 'rarfile.UNRAR_TOOL = "/app/bin/unrar"' \
> +    'rarfile.UNRAR_TOOL = "${unrar}/bin/unrar"'
> +    substituteInPlace src/nomm/core/archive_manager.py \
> +    --replace-fail 'rarfile.UNRAR_TOOL = "/app/bin/unrar"' \
> +    'rarfile.UNRAR_TOOL = "${unrar}/bin/unrar"'
> +    substituteInPlace src/nomm/core/archive_manager.py \
> +    --replace-fail '["7z", "x", archive_path, f"-o{destination_path}", "-y"],' \
> +    '["${p7zip}/bin/7za", "x", archive_path, f"-o{destination_path}", "-y"],'

I updated using @RoGreat solution.
