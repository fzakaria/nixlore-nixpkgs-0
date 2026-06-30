From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: unstable-2021-10-27 -> 0-unstable-2026-06-05; lepton: remove
Date: Tue, 30 Jun 2026 17:55:53 +0000
Message-ID: <536806.rc3500832831@nixpkgs.nixlore.dev>
In-Reply-To: <536806.patch.7bd25810990a@nixpkgs.nixlore.dev>
References: <536806@nixpkgs.nixlore.dev> <536806.patch.7bd25810990a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536806#discussion_r3500832831
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gb-backup/package.nix b/pkgs/by-name/gb/gb-backup/package.nix
> @@ -1,36 +1,30 @@
> [...]
> -  nativeBuildInputs = [ makeWrapper ];
> -
> -  nativeCheckInputs = [ lepton ];
> -
> -  postFixup = ''
> -    wrapProgram $out/bin/gb --prefix PATH : ${lib.makeBinPath [ lepton ]}
> -  '';
> +  buildInputs = [ fuse ];

gb uses a go library for fuse that doesn't rely on libfuse and I don't have this in my local package so I'm pretty sure this does nothing.
