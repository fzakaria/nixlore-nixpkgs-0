From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: 4.0.6.25-29387 -> 4.1.0.19-29668 for darwin
Date: Tue, 19 Aug 2025 15:04:58 +0000
Message-ID: <435017.rc2285562834@nixpkgs.nixlore.dev>
In-Reply-To: <435017.rc2285548153@nixpkgs.nixlore.dev>
References: <435017@nixpkgs.nixlore.dev> <435017.rc2285548153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435017#discussion_r2285562834
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/darwin.nix b/pkgs/by-name/we/wechat/darwin.nix
> @@ -16,7 +17,11 @@ stdenvNoCC.mkDerivation {
>      ;
>  
>    # dmg is APFS formatted
> -  nativeBuildInputs = [ _7zz ];

For some reasons 7z will complain that a link to `../xeditor/libxeditor_app.dylib` is "dangerous" despite the target exists and is still within the same framework.  Since the setup hook provided by `_7zz` doesn't allow setting args, we need a custom `unpackCmd`.

https://github.com/NixOS/nixpkgs/blob/20075955deac2583bb12f07151c2df830ef346b4/pkgs/by-name/_7/_7zz/setup-hook.sh#L2-L5
