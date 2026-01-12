From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: separate pname and version
Date: Mon, 12 Jan 2026 19:01:56 +0000
Message-ID: <479434.rc2683517783@nixpkgs.nixlore.dev>
In-Reply-To: <479434.patch.4aa7e6a971d4@nixpkgs.nixlore.dev>
References: <479434@nixpkgs.nixlore.dev> <479434.patch.4aa7e6a971d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479434#discussion_r2683517783
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
> @@ -10,14 +10,16 @@
> [...]
>    buildInputs ? [ ],
>    requireX ? false,
>    ...
>  }@attrs:
>  
>  stdenv.mkDerivation (
>    {
> +    inherit pname version;

Is there a need for this? `// attrs` is specified below.
