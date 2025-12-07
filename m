From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmeter: fix html generation + install check phase
Date: Sun, 07 Dec 2025 06:13:29 +0000
Message-ID: <460981.rc2596015295@nixpkgs.nixlore.dev>
In-Reply-To: <460981.rc2594992024@nixpkgs.nixlore.dev>
References: <460981@nixpkgs.nixlore.dev> <460981.rc2594992024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460981#discussion_r2596015295
X-GitHub-Login: Titaniumtown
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

Ok. I wasn't 100% sure about the behavior here with nix. Could you elaborate on what a "bulbs sandbox" is? Or is that a type for "build" or something similar haha. Just making sure I'm not missing anything :p
