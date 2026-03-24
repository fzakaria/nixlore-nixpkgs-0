From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: compile pyc at build time
Date: Tue, 24 Mar 2026 01:12:13 +0000
Message-ID: <502666.rc2978455324@nixpkgs.nixlore.dev>
In-Reply-To: <502666.rc2978231776@nixpkgs.nixlore.dev>
References: <502666@nixpkgs.nixlore.dev> <502666.rc2978231776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502666#discussion_r2978455324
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

Just want to add that the `installCheck` phase will also run the interpreter, but `-B` can make it not generate bytecode.
