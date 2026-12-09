From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: add python3 to PATH for agent integration hooks
Date: Wed, 09 Dec 2026 16:32:48 +0000
Message-ID: <599873.rc4859975094@nixpkgs.nixlore.dev>
In-Reply-To: <599873.patch.096da29b596d@nixpkgs.nixlore.dev>
References: <599873@nixpkgs.nixlore.dev> <599873.patch.096da29b596d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599873#discussion_r4859975094
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -39,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      installAgentSkills
>      installShellFiles
>    ]
> +  ++ lib.optional withPython makeWrapper

Nit: `makeBinaryWrapper` is the usual choice for a plain PATH wrapper around a native binary.
