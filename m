From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/llama-cpp: support model presets
Date: Sat, 07 Feb 2026 22:28:47 +0000
Message-ID: <487436.rc2778167424@nixpkgs.nixlore.dev>
In-Reply-To: <487436.patch.676d8fc1bc1f@nixpkgs.nixlore.dev>
References: <487436@nixpkgs.nixlore.dev> <487436.patch.676d8fc1bc1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487436#discussion_r2778167424
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -77,6 +109,9 @@ in
>        serviceConfig = {
>          Type = "idle";
>          KillSignal = "SIGINT";
> +        StateDirectory = "llama-cpp";
> +        WorkingDirectory = "/var/lib/llama-cpp";
> +        Environment = [ "LLAMA_CACHE=/var/lib/llama-cpp/cache" ];

Shouldn't a cache directory be under `/var/cache`?
