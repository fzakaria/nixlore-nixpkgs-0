From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Fri, 21 Aug 2026 11:26:41 +0000
Message-ID: <507477.rc3829802015@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3829802015
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +          sed -i "2i export PATH=\"${scriptPath}:\$PATH\"" "$script"
> +        fi
> +      done
> +
> +      # Replace self-update script (calls apt/dnf/pacman which don't exist on NixOS)
> +      cat > $out/opt/windscribe/scripts/install-update << 'EOF'
> +      #!/bin/bash
> +      echo "Windscribe updates on NixOS are managed through the windscribe-nix flake."

It shouldn't reference the thirdparty flake
