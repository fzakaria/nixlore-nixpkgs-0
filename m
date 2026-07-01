From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylandar: init at 1.5.0
Date: Wed, 01 Jul 2026 09:23:29 +0000
Message-ID: <536376.rc3504715723@nixpkgs.nixlore.dev>
In-Reply-To: <536376.patch.68ad5d240031@nixpkgs.nixlore.dev>
References: <536376@nixpkgs.nixlore.dev> <536376.patch.68ad5d240031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536376#discussion_r3504715723
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waylandar/package.nix b/pkgs/by-name/wa/waylandar/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    # Install scripts
> +    substitute ${initTheme} $out/bin/waylandar-init-theme --subst-var-by out $out
> +    substitute ${waylandarCli} $out/bin/waylandar --subst-var-by out $out
> +    substitute ${waylandarWidget} $out/bin/waylandar-widget --subst-var-by out $out
> +    substitute ${waylandarDashboard} $out/bin/waylandar-dashboard --subst-var-by out $out
> +
> +    chmod +x $out/bin/waylandar-init-theme $out/bin/waylandar $out/bin/waylandar-widget $out/bin/waylandar-dashboard

There's [`writeScriptBin`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-writeScriptBin) for that which will also mark the generated files as executeable. So you don't need this anymore.
