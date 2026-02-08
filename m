From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/llama-cpp: support model presets
Date: Sun, 08 Feb 2026 11:44:31 +0000
Message-ID: <487436.rc2779174461@nixpkgs.nixlore.dev>
In-Reply-To: <487436.rc2778167424@nixpkgs.nixlore.dev>
References: <487436@nixpkgs.nixlore.dev> <487436.rc2778167424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487436#discussion_r2779174461
X-GitHub-Login: bachp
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

@newAM Yes that makes more sense. I update the PR accordingly. It now also sets `CacheDirectory` and let's `LLAMA_CACHE` point there
