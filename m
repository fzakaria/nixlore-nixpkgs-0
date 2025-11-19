From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.2 -> 2.4.3
Date: Wed, 19 Nov 2025 16:44:42 +0000
Message-ID: <461294.rc2542810839@nixpkgs.nixlore.dev>
In-Reply-To: <461294.patch.b806c19e5560@nixpkgs.nixlore.dev>
References: <461294@nixpkgs.nixlore.dev> <461294.patch.b806c19e5560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461294#discussion_r2542810839
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -44,20 +45,26 @@ rustPlatform.buildRustPackage {
> [...]
> +    # Set service.sock path
> +    substituteInPlace $cargoDepsCopy/clash_verge_service_ipc-*/src/lib.rs \
> +      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock"
>      # Set verge-mihomo.sock path
> -    # In service mode, use /run/clash-verge-rev
> -    # In sidecar mode, use $XDG_RUNTIME_DIR or /run/user/$UID or /tmp
>      substituteInPlace src-tauri/src/utils/dirs.rs \
> -      --replace-fail '"/var/tmp", "/tmp"' '"/run/clash-verge-rev", &std::env::var("XDG_RUNTIME_DIR").unwrap_or_else(|_| std::env::var("UID").map(|uid| format!("/run/user/{}", uid)).unwrap_or_else(|_| "/tmp".to_string()))' \

Removing this handling and putting everything under `/run` apparently breaks "sidecar mode". XDG_RUNTIME_DIR should still be used, possibly below.
