From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Fri, 24 Oct 2025 00:12:29 +0000
Message-ID: <454768.rc2458070750@nixpkgs.nixlore.dev>
In-Reply-To: <454768.rc2455905514@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.rc2455905514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2458070750
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antec-flux-pro/package.nix b/pkgs/by-name/an/antec-flux-pro/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --replace "PathBuf::from(\"/etc/antec-flux-pro-display\");" \
> +      "PathBuf::from(\"$out/etc/antec-flux-pro-display\");"
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 ${finalAttrs.udevRules} $udev/lib/udev/rules.d/70-antec-flux-pro.rules
> +    install -D ${finalAttrs.configFile} $out/etc/antec-flux-pro-display/config.conf
> +  '';

That's cool! I didn't know about that!
