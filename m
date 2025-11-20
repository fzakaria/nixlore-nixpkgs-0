From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 2.4.2 -> 2.4.3
Date: Thu, 20 Nov 2025 04:06:51 +0000
Message-ID: <461294.rc2544260971@nixpkgs.nixlore.dev>
In-Reply-To: <461294.rc2542810839@nixpkgs.nixlore.dev>
References: <461294@nixpkgs.nixlore.dev> <461294.rc2542810839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461294#discussion_r2544260971
X-GitHub-Login: HHR2020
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

You are right, I added it back.
