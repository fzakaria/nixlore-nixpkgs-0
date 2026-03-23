From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Mon, 23 Mar 2026 23:46:53 +0000
Message-ID: <502666.rc2978231776@nixpkgs.nixlore.dev>
In-Reply-To: <502666.patch.207cdb9ef119@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev> <502666.patch.207cdb9ef119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#discussion_r2978231776
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
> @@ -88,9 +88,6 @@ stdenv.mkDerivation rec {
>      ./gsutil-disable-updates.patch
>    ];
>  
> -  # Prevent Python from writing bytecode to ensure build determinism
> -  env.PYTHONDONTWRITEBYTECODE = "1";
> -

There's no need to remove this line.  It can ensure that only the `compileall` invocation later can write bytecode.
