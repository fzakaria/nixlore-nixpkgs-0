From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Sun, 22 Mar 2026 18:22:41 +0000
Message-ID: <495854.rc2971877673@nixpkgs.nixlore.dev>
In-Reply-To: <495854.patch.159aee742f0b@nixpkgs.nixlore.dev>
References: <495854@nixpkgs.nixlore.dev> <495854.patch.159aee742f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854#discussion_r2971877673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrct2/update.sh b/pkgs/by-name/op/openrct2/update.sh
> @@ -0,0 +1,74 @@
> [...]
> +  old_sri=$(rg -A2 "$fragment" "$package_file" | rg -oP 'sha256-[^"]+')
> +  new_sri="${new_sris[$asset]}"
> +  if [[ "$old_sri" != "$new_sri" ]]; then
> +    sed -i "s|$old_sri|$new_sri|" "$package_file"
> +    echo "Updated $asset hash: $old_sri -> $new_sri"
> +  else
> +    echo "$asset hash unchanged."
> +  fi

```suggestion
  old_sri=$(rg -A2 "${asset_url_fragments[$asset]}" "$package_file" | rg -oP 'sha256-[^"]+')
  sed -i "s|$old_sri|${new_sris[$asset]}|" "$package_file"
```
