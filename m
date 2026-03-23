From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cwltool,python3Packages.{cwl-{upgrader,utils},schema-salad}}: fix build
Date: Mon, 23 Mar 2026 21:11:49 +0000
Message-ID: <502396.rc2977622867@nixpkgs.nixlore.dev>
In-Reply-To: <502396.patch.f3a633ab6c0b@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev> <502396.patch.f3a633ab6c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396#discussion_r2977622867
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
> @@ -75,6 +78,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    disabledTestPaths = [
>      "tests/test_udocker.py"
>      "tests/test_provenance.py"
> +  ]
> +  ++ lib.optionals (stdenv.isAaarch64 && stdenv.isLinux) [

```suggestion
  ++ lib.optionals (stdenv.isAarch64 && stdenv.isLinux) [
```
