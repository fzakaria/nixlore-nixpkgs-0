From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectrwm: 3.6.0 -> 3.7.0
Date: Tue, 23 Sep 2025 06:34:31 +0000
Message-ID: <445391.rc2371300664@nixpkgs.nixlore.dev>
In-Reply-To: <445391.patch.d4d15f153ca0@nixpkgs.nixlore.dev>
References: <445391@nixpkgs.nixlore.dev> <445391.patch.d4d15f153ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445391#discussion_r2371300664
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
> @@ -40,6 +44,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
> +  passthru.updateScript = writeShellScript "update-spectrwm" ''
> +    latestVersion=$(${lib.getExe curl} ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location https://api.github.com/repos/conformal/spectrwm/releases/latest | ${lib.getExe jq} --raw-output .tag_name | grep -oP '\d+' | paste -sd.)
> +    ${lib.getExe nix-update} spectrwm --version=$latestVersion
> +  '';

will plain nix-update-script not handle this?
