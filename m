From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Thu, 11 Dec 2025 22:14:10 +0000
Message-ID: <451424.rc2612246110@nixpkgs.nixlore.dev>
In-Reply-To: <451424.rc2607309054@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev> <451424.rc2607309054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#discussion_r2612246110
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -0,0 +1,49 @@
> [...]
> +              value =
> +                lib.optionalAttrs (value ? "meta") { meta = value.meta; }
> +                // lib.optionalAttrs (value ? "name") { name = value.name; }
> +                // lib.optionalAttrs (value ? "outputName") { outputName = value.outputName; }
> +                // lib.optionalAttrs (value ? "outputs") { outputs = value.outputs; }
> +                // lib.optionalAttrs (value ? "pname") { pname = value.pname; }
> +                // lib.optionalAttrs (value ? "system") { system = value.system; }
> +                // lib.optionalAttrs (value ? "version") { version = value.version; };

Did not do any performance checks on this, but makes sense to me.
