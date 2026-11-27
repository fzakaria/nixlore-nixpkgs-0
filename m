From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Fri, 27 Nov 2026 23:33:31 +0000
Message-ID: <581037.rc4724397994@nixpkgs.nixlore.dev>
In-Reply-To: <581037.patch.d45de89a0cc4@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.patch.d45de89a0cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4724397994
X-GitHub-Login: keenanweaver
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

```suggestion
    '["${lib.getExe p7zip}", "x", archive_path, f"-o{destination_path}", "-y"],'
```
