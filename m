From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 04 Sep 2026 22:14:54 +0000
Message-ID: <547612.rc3938215403@nixpkgs.nixlore.dev>
In-Reply-To: <547612.patch.e351ab90ce70@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.patch.e351ab90ce70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3938215403
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +    updateScript = writeScript "pnpm-update-script" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl jq common-updater-scripts
> +      set -eou pipefail
> +
> +      curl_github() {
> +          curl -L ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"

did a local test of this

```
bash-5.3$ GITHUB_TOKEN=123
bash-5.3$ set -x
bash-5.3$ curl -L ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com
+ curl -L ' -u ":123"' https://api.github.com
```

` -u ":123"` got treated as a whole arg
