From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Migrate to stestrCheckHook
Date: Wed, 05 Aug 2026 14:05:16 +0000
Message-ID: <549305.rc3721228058@nixpkgs.nixlore.dev>
In-Reply-To: <549305.r4864642017@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev> <549305.r4864642017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305#discussion_r3721228058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keystoneauth1/default.nix b/pkgs/development/python-modules/keystoneauth1/default.nix
> @@ -63,18 +63,17 @@ buildPythonPackage rec {
> [...]
>  
>    # test_keystoneauth_betamax_fixture is incompatible with urllib3 2.0.0
>    # https://bugs.launchpad.net/keystoneauth/+bug/2020112
> -  checkPhase = ''
> -    stestr run \
> -      -E "keystoneauth1.tests.unit.test_betamax_fixture.TestBetamaxFixture.test_keystoneauth_betamax_fixture"
> -  '';
> +  disabledTests = [

same as below
