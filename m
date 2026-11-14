From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Sat, 14 Nov 2026 05:45:16 +0000
Message-ID: <576559.rc4571762970@nixpkgs.nixlore.dev>
In-Reply-To: <576559.patch.8773b848e345@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev> <576559.patch.8773b848e345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#discussion_r4571762970
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
> @@ -2,92 +2,88 @@
> [...]
> -      homepage = "https://aws.amazon.com/cli/";
> -      changelog = "https://github.com/aws/aws-cli/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
> -      description = "Unified tool to manage your AWS services";
> -      license = lib.licenses.asl20;
> -      mainProgram = "aws";
> -      maintainers = with lib.maintainers; [ anthonyroussel ];
> +  passthru = {
> +    python = python3Packages.python; # for aws_shell

```suggestion
    inherit (python3Packages) python; # for aws_shell
```
