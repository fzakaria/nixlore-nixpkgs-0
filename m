From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: symlink /bin/microsoft-edge to /bin/microsoft-edge-stable
Date: Thu, 26 Feb 2026 18:31:44 +0000
Message-ID: <494405.rc2860667127@nixpkgs.nixlore.dev>
In-Reply-To: <494405.patch.815a78518bf7@nixpkgs.nixlore.dev>
References: <494405@nixpkgs.nixlore.dev> <494405.patch.815a78518bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494405#discussion_r2860667127
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -272,6 +275,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = lib.optionalString withSymlink ''

Correct me if I'm wrong, but wouldn't it be more correct to put it in the installPhase? That way downstream can override postInstall correctly.
