From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts-mod-vault: 1.3.0 -> 2.0.0
Date: Thu, 12 Mar 2026 00:43:20 +0000
Message-ID: <497061.rc2921676129@nixpkgs.nixlore.dev>
In-Reply-To: <497061.patch.51a40077dad0@nixpkgs.nixlore.dev>
References: <497061@nixpkgs.nixlore.dev> <497061.patch.51a40077dad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497061#discussion_r2921676129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -32,10 +37,38 @@ flutter329.buildFlutterApplication rec {
>  
>    nativeBuildInputs = [ copyDesktopItems ];
>  
> +  preBuild = ''
> +    cp ${writeText ".env" ''
> +      SUPABASE_URL=https://pdrmmvvtindfbpxlcdps.supabase.co
> +      SUPABASE_PUBLISHABLE_KEY=sb_publishable_CF6qzs1W8zd_hcVWHSCdVw__2SRB60p
> +    ''} .env

```suggestion
    echo 'SUPABASE_URL=https://pdrmmvvtindfbpxlcdps.supabase.co
    SUPABASE_PUBLISHABLE_KEY=sb_publishable_CF6qzs1W8zd_hcVWHSCdVw__2SRB60p' > .env
```
