From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drupal: config extend
Date: Wed, 30 Jul 2025 06:04:11 +0000
Message-ID: <428153.rc2241615702@nixpkgs.nixlore.dev>
In-Reply-To: <428153.rc2240685460@nixpkgs.nixlore.dev>
References: <428153@nixpkgs.nixlore.dev> <428153.rc2240685460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428153#discussion_r2241615702
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -347,20 +387,28 @@ in
> [...]
>  
> -                if [ ! -f "$settings" ]; then
> +                if [ ! -f "$settings_file" ]; then
>                    echo "Preparing settings.php for ${hostName}..."
> -                  cp "$defaultSettings" "$settings_file"
> +                  cp $defaultSettings $settings_file
> +                  printf "\n\n// NixOS settings file import."
> +                  printf "require dirname(__FILE__) . '/settings.nixos-${hostName}.php';\n" >> $settings_file

If you search for `EOF` in `pkgs`, you'll find many occurrences of the following pattern:
```bash
  cat > "$settings_file" <<'EOF'
// NixOS settings file import.
<?php
require dirname(__FILE__) . '/settings.nixos-${hostName}.php';
EOF
```
