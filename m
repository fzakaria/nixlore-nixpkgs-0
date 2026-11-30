From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Mon, 30 Nov 2026 20:12:02 +0000
Message-ID: <581960.rc4744863428@nixpkgs.nixlore.dev>
In-Reply-To: <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.patch.49c8172d27e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4744863428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
> @@ -99,10 +90,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    tests = {
> +      deps = testers.testEqualContents {
> +        assertion = "vendored lockfile matches upstream lockfile";
> +        actual = ./deps.nix;
> +        expected = runCommand "${finalAttrs.pname}-formatted-deps/packages.nix-${finalAttrs.version}" {
> +          nativeBuildInputs = [ nixfmt ];
> +        } "nixfmt - < ${finalAttrs.src}/deps/packages.nix > $out";
> +      };

We should have an update script which ensures the package is properly updated. Also the zig hook should be checking this, but that is probably to big for this PR.
