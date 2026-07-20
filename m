From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: patch CVE-2026-14476
Date: Mon, 20 Jul 2026 10:23:05 +0000
Message-ID: <543769.rc3613559887@nixpkgs.nixlore.dev>
In-Reply-To: <543769.patch.ee4b7e100e88@nixpkgs.nixlore.dev>
References: <543769@nixpkgs.nixlore.dev> <543769.patch.ee4b7e100e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543769#discussion_r3613559887
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
> @@ -78,6 +79,13 @@ stdenv.mkDerivation (finalAttrs: {
>      # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
>      # Fix Kerberos Support version for PAC responder
>      #./fix-kerberos-version.patch
> +
> +    # Remove once a release containing this upstream fix is packaged.
> +    (fetchpatch2 {
> +      name = "CVE-2026-14476.patch";
> +      url = "https://github.com/SSSD/sssd/commit/c29b9ed03c40c1347f02ff039636cf298cc655d4.patch?full_index=1";

Why not pick https://github.com/SSSD/sssd/commit/ba207eab76ff5253662a763b9b6e9ea42f03d31b ?
The commit you fetched is not present on any upstream branches, so it looks a bit odd.
