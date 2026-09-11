From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: 1.44.21 -> 1.45.56
Date: Fri, 11 Sep 2026 03:59:02 +0000
Message-ID: <547241.rc3985797448@nixpkgs.nixlore.dev>
In-Reply-To: <547241.patch.76cfb593a5bf@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev> <547241.patch.76cfb593a5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241#discussion_r3985797448
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -369,6 +369,9 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTestPaths = [

Moto still has two failing tests with this botocore update. The RDS test uses `RoleArn="a-different-role"`, which is below the new 20-character minimum. The Lambda test uses `UUID="1"`, below the new 36-character minimum.

Please patch the fixtures to use a valid role ARN and an unused valid UUID, or temporarily disable just these two tests.
