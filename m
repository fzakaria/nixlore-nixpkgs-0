From: "ConnorNelson" <ConnorNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf: init at 1.0.0-beta.18
Date: Tue, 20 Oct 2026 00:44:54 +0000
Message-ID: <569193.rc4320341983@nixpkgs.nixlore.dev>
In-Reply-To: <569193.patch.dd23b92c6c38@nixpkgs.nixlore.dev>
References: <569193@nixpkgs.nixlore.dev> <569193.patch.dd23b92c6c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569193#discussion_r4320341983
X-GitHub-Login: ConnorNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cf/package.nix b/pkgs/by-name/cf/cf/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +      version
> +      src
> +      pnpmWorkspaces
> +      ;
> +    pnpm = pnpm_12;
> +    fetcherVersion = 4;
> +    # Avoid pnpm's macOS clone probe leaving v11/links in the dependency archive.
> +    pnpmInstallFlags = [ "--package-import-method=copy" ];

This fixes the aarch64-darwin failure. It looks like #565315's fetcher version 5 will also fix this, once merged, but I think that this workaround makes sense and is simple enough for now.
