From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Fri, 13 Nov 2026 14:46:44 +0000
Message-ID: <579213.rc4564701117@nixpkgs.nixlore.dev>
In-Reply-To: <579213.r5892948238@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev> <579213.r5892948238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#discussion_r4564701117
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -104,326 +107,381 @@ let
> [...]
> +    };
> +  });
> +in
> +if extensionPack == null then
> +  base
> +else
> +  symlinkJoin {
> +    pname = base.pname + "-extpak";

Should probably read `-extpack`.
