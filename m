From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Mon, 23 Nov 2026 14:45:05 +0000
Message-ID: <496059.rc4667360326@nixpkgs.nixlore.dev>
In-Reply-To: <496059.patch.8138553f2879@nixpkgs.nixlore.dev>
References: <496059@nixpkgs.nixlore.dev> <496059.patch.8138553f2879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059#discussion_r4667360326
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-auditable/builder.nix b/pkgs/by-name/ca/cargo-auditable/builder.nix
> @@ -66,7 +65,8 @@ lib.extendMkDerivation {
>              asl20
>            ];
>          maintainers = with lib.maintainers; [ RossSmyth ];
> -        broken = stdenv.hostPlatform != stdenv.buildPlatform;
> +        broken =
> +          stdenv.hostPlatform != stdenv.buildPlatform || stdenv.targetPlatform.isUefi;

Add a comment for UEFI and explain this is because the driver assumes Unix-style arguments (`-`) and UEFI linkage uses Windows-style arguments (`/`).
