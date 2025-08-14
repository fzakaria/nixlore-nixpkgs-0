From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 00:26:45 +0000
Message-ID: <433252.rc2274921498@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2273330636@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2273330636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2274921498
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

I was under the impression that propagation was necessary to make the CMake modules appear for transitive dependencies, but maybe that is not the case. I will test it out and report back
