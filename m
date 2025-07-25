From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Fri, 25 Jul 2025 12:15:11 +0000
Message-ID: <427863.rc2230937403@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2230937403
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  prePatch = ''
> +    sed -i '
> +      s/add_requires("s7 "..S7_VERSION, {system=false})/add_requires("s7")/;
> +      s/add_requires("tbox " .. TBOX_VERSION, {system=false, configs=tbox_configs})/add_requires("tbox", {configs=tbox_configs})/;
> +      s/add_requires("emscripten .*")/add_requires("emscripten")/
> +    ' xmake.lua

It's easier to understand and maintain if you use a patch here.
