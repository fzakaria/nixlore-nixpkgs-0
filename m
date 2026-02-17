From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 14:44:03 +0000
Message-ID: <491267.rc2817411272@nixpkgs.nixlore.dev>
In-Reply-To: <491267.patch.3b97e45b81a0@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev> <491267.patch.3b97e45b81a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#discussion_r2817411272
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -42,18 +136,13 @@ stdenv.mkDerivation {
> [...]
> -    ];
> -    # partial source code available under MIT license at https://github.com/DvdKhl/AVDump3
> -    license = with lib.licenses; [
> -      mit
> -      unfree
> -    ];
> +    homepage = "https://github.com/DvdKhl/AVDump3";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

Being a bit pedantic here, but technically not entirely from source due to the nugget packages being downloaded as bytecode from nuget.org
