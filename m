From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-continuwuity: 0.5.6 -> 0.5.7
Date: Sun, 19 Apr 2026 19:09:49 +0000
Message-ID: <510990.rc3107355458@nixpkgs.nixlore.dev>
In-Reply-To: <510990.patch.2551cbd83adf@nixpkgs.nixlore.dev>
References: <510990@nixpkgs.nixlore.dev> <510990.patch.2551cbd83adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510990#discussion_r3107355458
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -23,47 +23,22 @@ let
> [...]
> -              # we use rust-rocksdb via C interface and dont need C++ RTTI
> -              (lib.cmakeBool "USE_RTTI" false)
> -              (lib.cmakeBool "WITH_TRACE_TOOLS" false)
> -            ];
>            outputs = [ "out" ];
>  
> +          # Unset postPatch, as upstream's version override breaks version-specific sed calls in the original package
> +          postPatch = "";

Because of the version set here, I don't believe you need this.
