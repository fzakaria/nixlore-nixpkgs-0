From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charles5: 5.0 -> 5.0.3
Date: Wed, 07 Jan 2026 04:53:11 +0000
Message-ID: <477629.rc2667062149@nixpkgs.nixlore.dev>
In-Reply-To: <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev> <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629#discussion_r2667062149
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -88,16 +93,27 @@ let
> [...]
>        jdk = openjdk17-bootstrap;
> +      updateScript = writeScript "update-charles" ''
> +        #!/usr/bin/env nix-shell
> +        #!nix-shell -i bash -p curl gnugrep common-updater-scripts
> +
> +        set -eu -o pipefail
> +
> +        version=$(curl -s https://www.charlesproxy.com/download/ | grep -oP 'Version \K[0-9.]+' | head -n1)

The version extraction relies on scraping HTML with a regex pattern, which is fragile and may break if the website's structure changes. Consider using a more robust method such as:
- Parsing a structured format (JSON, XML) if available from the vendor
- Using a proper HTML parser (like libxml2's xmllint)
- Documenting the expected HTML structure for future maintainers

The current pattern assumes "Version X.Y.Z" appears in a specific format on the download page, which may not be reliable long-term.
```suggestion
        #!nix-shell -i bash -p curl gnugrep common-updater-scripts libxml2

        set -eu -o pipefail

        # Extract the first text node containing "Version " from the HTML, then parse out the version number.
        # XPath: find the first text() that contains "Version " anywhere on the page.
        version=$(
          curl -s https://www.charlesproxy.com/download/ \
            | xmllint --html --xpath 'string(//text()[contains(., "Version ")][1])' - 2>/dev/null \
            | grep -oP '[0-9.]+' \
            | head -n1
        )
```
