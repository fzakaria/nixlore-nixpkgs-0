From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Sat, 06 Dec 2025 15:09:02 +0000
Message-ID: <460981.rc2594992899@nixpkgs.nixlore.dev>
In-Reply-To: <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev> <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#discussion_r2594992899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
> @@ -20,38 +21,167 @@ stdenv.mkDerivation rec {
> [...]
> +    1699123202000,200,HTTP Request,500,Internal Server Error,Thread Group 1-1,text,false,Server Error,512,113,1,1,https://example.com/,180,0,40
> +    EOF
> +
> +        # Test HTML report generation (regression test for Nix store read-only issue)
> +        echo "Generating HTML report..."
> +        # We test from a temporary directory to ensure we're testing the installed version
> +        # not the build directory version (which might have writable files)
> +        cp test-results.jtl /tmp/

We should use mktemp just to be sure
