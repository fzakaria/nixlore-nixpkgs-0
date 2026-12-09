From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xercesc: modernize
Date: Wed, 09 Dec 2026 02:02:36 +0000
Message-ID: <599667.rc4850557704@nixpkgs.nixlore.dev>
In-Reply-To: <599667.patch.0598b3e4cef8@nixpkgs.nixlore.dev>
References: <599667@nixpkgs.nixlore.dev> <599667.patch.0598b3e4cef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599667#discussion_r4850557704
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xercesc/package.nix b/pkgs/by-name/xe/xercesc/package.nix
> @@ -1,37 +1,51 @@
> [...]
> +    repo = "xerces-c";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-zdyA3+4TjE3oDZcWHBH7PyUXY2Z0sxoXEM0F8wrMxko=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "set(CMAKE_CXX_STANDARD 14)" "set(CMAKE_CXX_STANDARD 17)"

doing something like this:

`-DCMAKE_CXX_STANDARD=17`

doesn't work :(
