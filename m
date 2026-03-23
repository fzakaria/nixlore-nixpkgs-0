From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adb-enhanced: fix build
Date: Mon, 23 Mar 2026 20:42:50 +0000
Message-ID: <502398.rc2977490402@nixpkgs.nixlore.dev>
In-Reply-To: <502398.rc2977231067@nixpkgs.nixlore.dev>
References: <502398@nixpkgs.nixlore.dev> <502398.rc2977231067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502398#discussion_r2977490402
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace adbe/adb_enhanced.py \
> -      --replace-fail "cmd = 'java" "cmd = '${jdk11}/bin/java"
> +      --replace-fail "java" "${lib.getExe jdk11}"

Yeah i gues that avoid matching the comments! Did not thought of that trick :p
