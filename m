From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 08:38:15 +0000
Message-ID: <447265.rc2390353611@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2390335736@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2390335736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390353611
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,103 @@
> [...]
> +        version: .version,
> +        hashes: .platforms | with_entries(
> +          select(.key | test("^(darwin|linux)-(x64|arm64)$"))
> +          | .value = "sha256:\(.value.checksum)"
> +        )
> +      }'
> +    )"
> +    echo "$output" > "${toString manifestFile}"

in my tests it did not make a difference, but we could also inline `./manifest.json` instead of using `manifestFile` if desired 😄
