From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitime: unbreak
Date: Tue, 14 Apr 2026 18:46:30 +0000
Message-ID: <510046.rc3081684781@nixpkgs.nixlore.dev>
In-Reply-To: <510046.patch.fc78ff4d81bf@nixpkgs.nixlore.dev>
References: <510046@nixpkgs.nixlore.dev> <510046.patch.fc78ff4d81bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510046#discussion_r3081684781
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
> @@ -40,10 +41,22 @@ buildPythonPackage rec {
> [...]
>    doCheck = !stdenv.hostPlatform.isDarwin; # tests hang indefinitely
>  
> +  disabledTests = [
> +    # [doctest] nitime.tests.test_timeseries.test_UniformTime_repr
> +    # Expected:
> +    #     UniformTime([    0.,  1000.,  2000.,  3000.,  4000.], time_unit='ms')
> +    # Got:
> +    #     UniformTime([   0., 1000., 2000., 3000., 4000.], time_unit='ms')

What's the difference?
