From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] happy-coder: migrate to monorepo source
Date: Tue, 31 Mar 2026 16:24:48 +0000
Message-ID: <492656.rc3016977279@nixpkgs.nixlore.dev>
In-Reply-To: <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
References: <492656@nixpkgs.nixlore.dev> <492656.patch.f74f4e07652a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492656#discussion_r3016977279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/happy-coder/package.nix b/pkgs/by-name/ha/happy-coder/package.nix
> @@ -4,56 +4,99 @@
> [...]
> +    # Install the built workspace dependency
> +    rm -rf "$packageOut/node_modules/@slopus/happy-wire"
> +    mkdir -p "$packageOut/node_modules/@slopus/happy-wire"
> +    cp -r packages/happy-wire/dist "$packageOut/node_modules/@slopus/happy-wire/dist"
> +    cp packages/happy-wire/package.json "$packageOut/node_modules/@slopus/happy-wire/package.json"
> +
> +    # Remove all dangling symlinks (workspace artifacts)
> +    find "$packageOut/node_modules" -xtype l -delete

Not great that we have so many. Can we solve this somehow different?
