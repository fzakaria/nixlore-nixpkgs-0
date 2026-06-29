From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylandar: init at 1.5.0
Date: Mon, 29 Jun 2026 05:17:17 +0000
Message-ID: <536376.rc3489451892@nixpkgs.nixlore.dev>
In-Reply-To: <536376.patch.68ad5d240031@nixpkgs.nixlore.dev>
References: <536376@nixpkgs.nixlore.dev> <536376.patch.68ad5d240031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536376#discussion_r3489451892
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waylandar/package.nix b/pkgs/by-name/wa/waylandar/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    rm -f $out/share/waylandar/frontend/qmldir
> +
> +    # Python backend CLI entry point
> +    cat > $out/bin/waylandar <<SCRIPT
> +    #!${bash}/bin/bash
> +    exec ${pythonEnv}/bin/python $out/share/waylandar/backend/sync.py "\$@"
> +    SCRIPT
> +    chmod +x $out/bin/waylandar

hm... I think there's a better way than creating a script within bash for example by using [`writeShellScript`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeShellScript).
