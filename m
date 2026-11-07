From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Sat, 07 Nov 2026 17:24:27 +0000
Message-ID: <561246.rc4503001843@nixpkgs.nixlore.dev>
In-Reply-To: <561246.patch.49f19d413765@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev> <561246.patch.49f19d413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#discussion_r4503001843
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client.nix b/pkgs/by-name/cl/cleanuparr/qbittorrent-net-client.nix
> @@ -0,0 +1,45 @@
> [...]
> +  projectFile = "src/QBittorrent.Client/QBittorrent.Client.csproj";
> +
> +  nugetDeps = ./qbittorrent-net-client-deps.json;
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  postPatch = ''
> +    perl -0777 -pi -e 's/<TargetFrameworks?>[\s\S]*?<\/TargetFrameworks?>/<TargetFramework>net10.0<\/TargetFramework>/g' \

couldn't we use `substituteInPlace <file> --replace-fail 'old' 'new'` instead of this perl regex?
