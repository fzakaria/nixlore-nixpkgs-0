From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convoyeur: init at 0.1.1
Date: Fri, 13 Mar 2026 08:54:39 +0000
Message-ID: <499017.rc2929896328@nixpkgs.nixlore.dev>
In-Reply-To: <499017.rc2923436792@nixpkgs.nixlore.dev>
References: <499017@nixpkgs.nixlore.dev> <499017.rc2923436792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499017#discussion_r2929896328
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/convoyeur/package.nix b/pkgs/by-name/co/convoyeur/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "IRCv3 FILEHOST extension adapter to external file upload services";
> +    homepage = "https://codeberg.org/classabbyamp/convoyeur";
> +    mainProgram = "convoyeur";
> +    license = lib.licenses.liliq-p-11;
> +    platforms = lib.platforms.linux;

In that case, leave it unspecified, and it will default to all platforms supported by Rust.  lib.platforms.all overrides that to include even platforms Rust can't build for.
