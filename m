From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 17:50:32 +0000
Message-ID: <478977.rc2702600963@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702600963
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +    # Create sysusers config
> +    echo "u zapret2 - \"zapret2 Anti-DPI software\"" > $out/etc/sysusers.d/zapret2.conf
> +
> +    # Create symlinks
> +    ln -s $out/opt/zapret2/init.d/sysv/zapret2 $out/bin/zapret2
> +    ln -s $out/opt/zapret2/ip2net/ip2net $out/bin/ip2net
> +    ln -s $out/opt/zapret2/mdig/mdig    $out/bin/mdig
> +    ln -s $out/opt/zapret2/nfq2/nfqws2  $out/bin/nfqws2

Why copy the binaries into `zapret2` then symlink them to `bin`? Why not just directly copy to `bin`?
