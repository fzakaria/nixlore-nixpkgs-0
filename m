From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: add versionCheckHook
Date: Wed, 05 Nov 2025 21:23:09 +0000
Message-ID: <458726.rc2496222590@nixpkgs.nixlore.dev>
In-Reply-To: <458726.rc2494523830@nixpkgs.nixlore.dev>
References: <458726@nixpkgs.nixlore.dev> <458726.rc2494523830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458726#discussion_r2496222590
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -218,12 +225,16 @@ llvmStdenv.mkDerivation (finalAttrs: {
> [...]
>      description = "Column-oriented database management system";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [
> -      thevar1able
> -    ];
> +    changelog = "https://github.com/ClickHouse/ClickHouse/blob/v${version}/CHANGELOG.md";
> +
> +    mainProgram = "clickhouse";

There is also local, keeper-client and other utilities. I suggest to leave it as is, and not to override default launch behavior ClickHouse maintains.
