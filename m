From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Tue, 12 Aug 2025 06:55:24 +0000
Message-ID: <431206.rc2268787824@nixpkgs.nixlore.dev>
In-Reply-To: <431206.rc2266180079@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev> <431206.rc2266180079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#discussion_r2268787824
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -23,6 +23,7 @@
>    pkg-config,
>    python3Packages,
>    spaceNavSupport ? stdenv.hostPlatform.isLinux,
> +  smeshSupport ? false, # segfaults at runtime, disabled for now

The pain with mpi starts here: https://github.com/FreeCAD/FreeCAD/blob/fc3ae475e6a933d48f368d344699061e3a656da6/cMake/FreeCAD_Helpers/SetupSalomeSMESH.cmake#L123-L128
That said, it seems this would only break Med Fichier which we don't have in nix? So yes we can probably just remove mpi and leave smesh.

The runtime crash i remembered was in https://github.com/NixOS/nixpkgs/pull/408577, which does crash in the salome smesh code according to the trace. However, it seems smesh might not be the issue here, considering smesh does work in other contexts. So i'll remove that flag.
