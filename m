From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Mon, 21 Sep 2026 08:51:35 +0000
Message-ID: <541612.rc4060546885@nixpkgs.nixlore.dev>
In-Reply-To: <541612.patch.5db2eff14aa6@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev> <541612.patch.5db2eff14aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#discussion_r4060546885
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    package_info = writeText "${finalAttrs.pname}-package_info" (
> +      lib.generators.toKeyValue { } {
> +        PackageAuthor = "[NixOS](https://nixos.org)";
> +        PackageVersion = finalAttrs.version;
> +        UpdateMethod = "External";
> +        UpdateMethodMessage = "Whisparr is managed by Nix. Update it through your system configuration.";
> +      }
> +    );

Approved again (although I don't have permission to merge this unfortunately). One nit again - which I am myself unsure of: Does this belong in passthru? You might be able to inline it with a let at postInstall.
