From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Fri, 27 Nov 2026 06:29:38 +0000
Message-ID: <576559.rc4716348662@nixpkgs.nixlore.dev>
In-Reply-To: <576559.rc4571756921@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev> <576559.rc4571756921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#discussion_r4716348662
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
> @@ -2,92 +2,88 @@
> [...]
> -      description = "Unified tool to manage your AWS services";
> -      license = lib.licenses.asl20;
> -      mainProgram = "aws";
> -      maintainers = with lib.maintainers; [ anthonyroussel ];
> +  passthru = {
> +    python = python3Packages.python; # for aws_shell
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version=skip" ];

removed
