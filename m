From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: 4.0.6.25-29387 -> 4.1.0.19-29668 for darwin
Date: Tue, 19 Aug 2025 15:08:17 +0000
Message-ID: <435017.rc2285570899@nixpkgs.nixlore.dev>
In-Reply-To: <435017.rc2285548153@nixpkgs.nixlore.dev>
References: <435017@nixpkgs.nixlore.dev> <435017.rc2285548153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435017#discussion_r2285570899
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/darwin.nix b/pkgs/by-name/we/wechat/darwin.nix
> @@ -16,7 +17,11 @@ stdenvNoCC.mkDerivation {
>      ;
>  
>    # dmg is APFS formatted
> -  nativeBuildInputs = [ _7zz ];

But specifying a build-time dependency in that way breaks cross compilation as splicing won't be applied. Could you try not to remove `nativeBuildInputs` or use `buildPackages`?
