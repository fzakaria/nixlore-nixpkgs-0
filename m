From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-langservers-extracted: extract directly from vscodium
Date: Tue, 23 Jun 2026 15:42:14 +0000
Message-ID: <531798.rc3461015419@nixpkgs.nixlore.dev>
In-Reply-To: <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
References: <531798@nixpkgs.nixlore.dev> <531798.patch.435c65e2b043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531798#discussion_r3461015419
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vscode-langservers-extracted/package.nix b/pkgs/by-name/vs/vscode-langservers-extracted/package.nix
> @@ -1,56 +1,85 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ]
> +  # The Darwin release is a zip.
> +  # stdenv unpacks the Linux tarball (tar.gz) natively.
> +  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin unzip;
> +
> +  strictDeps = true;

Maybe in a separate commit, would you consider also enabling `__structuredAttrs`? Strictly, that's out-of-scope for this PR, but it's nice to do when it's low-effort, as part of the effort to get Nixpkgs' leaf-packages using structuredAttrs.

(entirely optional, not blocking)
