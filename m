From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Sat, 06 Dec 2025 15:08:19 +0000
Message-ID: <460981.rc2594992024@nixpkgs.nixlore.dev>
In-Reply-To: <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev> <460981.patch.267b031d77db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#discussion_r2594992024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jm/jmeter/package.nix b/pkgs/by-name/jm/jmeter/package.nix
> @@ -20,38 +21,167 @@ stdenv.mkDerivation rec {
> [...]
> +        grep -q "Apache JMeter Dashboard" /tmp/test-report/index.html || (echo "ERROR: Invalid HTML content" && exit 1)
> +
> +        # Verify statistics contain the test data
> +        grep -q "HTTP Request" /tmp/test-report/statistics.json || (echo "ERROR: Test data not found in statistics" && exit 1)
> +
> +        echo "HTML report generation test passed!"
> +
> +        # Cleanup

We don't need to clean up things in the bulbs sandbox
