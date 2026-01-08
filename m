From: "pltrz" <pltrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oils-for-unix: expose both available shells provided by the upstream project
Date: Thu, 08 Jan 2026 20:35:23 +0000
Message-ID: <478139.rc2673810145@nixpkgs.nixlore.dev>
In-Reply-To: <478139.rc2673243090@nixpkgs.nixlore.dev>
References: <478139@nixpkgs.nixlore.dev> <478139.rc2673243090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478139#discussion_r2673810145
X-GitHub-Login: pltrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oils-for-unix/package.nix b/pkgs/by-name/oi/oils-for-unix/package.nix
> @@ -74,10 +80,28 @@ stdenv.mkDerivation rec {
> [...]
> +            mainProgram = shellName;
> +          };
> +        };
> +    in
> +    {
> +      osh = mkShell "osh";
> +      ysh = mkShell "ysh";
> +      shells = {

@mkg20001 FYI: removed the `shells` namespace since I didn't see any other shell packages using such a pattern.
