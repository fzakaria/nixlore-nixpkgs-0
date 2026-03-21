From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: fix build
Date: Sat, 21 Mar 2026 10:31:37 +0000
Message-ID: <501899.rc2969426674@nixpkgs.nixlore.dev>
In-Reply-To: <501899.patch.fd0621d03705@nixpkgs.nixlore.dev>
References: <501899@nixpkgs.nixlore.dev> <501899.patch.fd0621d03705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501899#discussion_r2969426674
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -89,16 +89,22 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    + ''
> +      substituteInPlace chromadb/config.py \
> +        --replace-fail "anonymized_telemetry: bool = True" \
> +                       "anonymized_telemetry: bool = False"
> +    ''
> +    # error: queries overflow the depth limit!
> +    + ''
> +      sed -i '1i #![recursion_limit = "256"]' rust/segment/src/lib.rs

I don't like, but I couldn't find another way either
