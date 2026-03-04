From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Bulk replace `http://` with `https://`
Date: Wed, 04 Mar 2026 23:10:55 +0000
Message-ID: <496560.rc2886617999@nixpkgs.nixlore.dev>
In-Reply-To: <496560.rc2886526298@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev> <496560.rc2886526298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560#discussion_r2886617999
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "timbreid";
>  
>    src = fetchurl {
> -    url = "http://williambrent.conflations.com/pd/timbreID-${finalAttrs.version}-src.zip";
> +    url = "https://williambrent.conflations.com/pd/timbreID-${finalAttrs.version}-src.zip";

I think this might be a bug in my script. I think the logic of `nix build --rebuild || nix build --option substitute false` is wrong, because the first build might pull the substitute to the store, and even if it fails the second one will succeed because the substitute is already in the store. I'll fix that and regenerate the PR overnight.
