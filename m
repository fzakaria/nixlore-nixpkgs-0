From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 15:54:17 +0000
Message-ID: <491267.rc2817777703@nixpkgs.nixlore.dev>
In-Reply-To: <491267.rc2817411272@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev> <491267.rc2817411272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#discussion_r2817777703
X-GitHub-Login: corngood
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

I think it's fine because it's not meant to be cumulative (I assume), and we set `meta.sourceProvenance` on the nuget packages.
