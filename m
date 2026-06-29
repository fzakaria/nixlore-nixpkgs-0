From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.18.4 -> 1.19.4
Date: Mon, 29 Jun 2026 15:50:21 +0000
Message-ID: <533877.rc3492979933@nixpkgs.nixlore.dev>
In-Reply-To: <533877.patch.bde45f4b4979@nixpkgs.nixlore.dev>
References: <533877@nixpkgs.nixlore.dev> <533877.patch.bde45f4b4979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533877#discussion_r3492979933
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -28,32 +28,35 @@ in
> [...]
> -  #     'export const APP_VERSION = "${finalAttrs.version}";'
> -  # '';
> +  postPatch = ''
> +    substituteInPlace server/lib/consts.ts --replace-fail \
> +      'export const APP_VERSION = "${lib.versions.majorMinor finalAttrs.version + ".0"}";' \
> +      'export const APP_VERSION = "${finalAttrs.version}";'
> +    # remove the proprietary code
> +    rm -rf server/private

It's best to have this in `postUnpack`.
