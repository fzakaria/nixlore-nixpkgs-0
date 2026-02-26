From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: symlink /bin/microsoft-edge to /bin/microsoft-edge-stable
Date: Thu, 26 Feb 2026 19:12:18 +0000
Message-ID: <494405.rc2860839042@nixpkgs.nixlore.dev>
In-Reply-To: <494405.rc2860667127@nixpkgs.nixlore.dev>
References: <494405@nixpkgs.nixlore.dev> <494405.rc2860667127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494405#discussion_r2860839042
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
> @@ -272,6 +275,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = lib.optionalString withSymlink ''

Either approach works for me. I used that method previously in a closed PR but wasn't certain if it was the optimal solution. This time, I followed the pattern established by the other google-chrome maintainer.

Since I maintain both `microsoft-edge` and `google-chrome` I see some benefit to having both as similar as possible to simplify maintenance but if you prefer in installPhase I'm okay with it.
