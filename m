From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sat, 28 Nov 2026 05:33:02 +0000
Message-ID: <581037.rc4725683053@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724397994@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724397994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4725683053
X-GitHub-Login: RoGreat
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

I put this into the wrapper instead of patching here: https://github.com/RoGreat/nur-packages/blob/dc57b6f9b3fb2ff7e1f6f07d424d93900901ac58/pkgs/stable/nomm/package.nix#L96-L106

```nix

  dontWrapGApps = true;

  preFixup = ''
    makeWrapperArgs+=(
        "''${gappsWrapperArgs[@]}"
        --set PATH ${
          lib.makeBinPath [
            glib.dev # glib-compile-resources
            p7zip # 7z
          ]
        }
    )
  '';
```
