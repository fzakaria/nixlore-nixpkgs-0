From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: unstable-2021-10-27 -> 0-unstable-2026-06-05; lepton: remove
Date: Wed, 01 Jul 2026 21:12:15 +0000
Message-ID: <536806.rc3509062742@nixpkgs.nixlore.dev>
In-Reply-To: <536806.patch.7bd25810990a@nixpkgs.nixlore.dev>
References: <536806@nixpkgs.nixlore.dev> <536806.patch.7bd25810990a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536806#discussion_r3509062742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gb-backup/package.nix b/pkgs/by-name/gb/gb-backup/package.nix
> @@ -1,36 +1,27 @@
> [...]
> -  nativeBuildInputs = [ makeWrapper ];
> -
> -  nativeCheckInputs = [ lepton ];
> -
> -  postFixup = ''
> -    wrapProgram $out/bin/gb --prefix PATH : ${lib.makeBinPath [ lepton ]}
> -  '';
> +  vendorHash = "sha256-fjOIp2LUBaAPAPMxU2T+qbIQZgmVa0vNPYzW2hOsBr8=";

```suggestion
  vendorHash = "sha256-fjOIp2LUBaAPAPMxU2T+qbIQZgmVa0vNPYzW2hOsBr8=";
  
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
