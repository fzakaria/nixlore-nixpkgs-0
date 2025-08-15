From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Fri, 15 Aug 2025 01:07:22 +0000
Message-ID: <433252.rc2278031816@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2273330636@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2273330636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2278031816
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -51,8 +58,19 @@ stdenv.mkDerivation rec {
>      rapidjson
>    ];
>  
> +  propagatedBuildInputs = lib.optional withVtk vtkWithoutOcct;

Just validated this locally, you're right; I removed the propagation.
