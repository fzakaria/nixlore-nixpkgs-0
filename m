From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cwltool,python3Packages.{cwl-{upgrader,utils},schema-salad}}: fix build
Date: Mon, 23 Mar 2026 21:13:39 +0000
Message-ID: <502396.rc2977631389@nixpkgs.nixlore.dev>
In-Reply-To: <502396.rc2977622867@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev> <502396.rc2977622867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396#discussion_r2977631389
X-GitHub-Login: Sigmanificient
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

:dizzy_face:
