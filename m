From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:22:07 +0000
Message-ID: <518105.rc4393704653@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393704653
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/update.sh b/pkgs/by-name/ak/akeyless/update.sh
> @@ -0,0 +1,73 @@
> [...]
> +# The formula is used solely for version detection — it reliably tracks releases
> +# and is more up-to-date than the official changelog at
> +# https://download.akeyless.io/Akeyless_Changelog/cli.yaml, which lags by at
> +# least one release. Hashes are fetched directly from upstream (see below).
> +formula=$(curl --silent --fail "$FORMULA_URL")
> +
> +# Parse version
> +new_version=$(printf '%s\n' "$formula" | grep -oE 'version "[0-9.]+"' | grep -oE '[0-9.]+')

Not a fan of depending on another packaging format (Homebrew) for version detection.

And I don't get the comment on `cli.yaml` not being up-to-date. There was a release on October 26th (yesterday), and it is mentioned in the YAML file. The URL in this comment serves exactly the same file as `https://rest.akeyless.io/Akeyless_Changelog/cli.yaml` (same SHA-256), and its first entry is 1.155.0.

Sure, relying on it would need some kind of fragile parsing, since there's no explicit field with the latest version string, but at least we would rely on "real" upstream data.

Anyway, there's https://akeyless-cli.s3.us-east-2.amazonaws.com/cli/latest/version, which gives the latest version as plain text (`1.155.0`). The CLI itself reads it for its update check.
