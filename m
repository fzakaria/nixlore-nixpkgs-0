From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Mon, 08 Jun 2026 18:46:00 +0000
Message-ID: <528626.rc3375577168@nixpkgs.nixlore.dev>
In-Reply-To: <528626.rc3374560351@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.rc3374560351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3375577168
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -2,168 +2,156 @@
> [...]
> +      description = "llama.cpp HTTP server";
> +      wants = [ "network.target" ];
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> 
>        serviceConfig = {
> -        Type = "idle";
> -        KillSignal = "SIGINT";

Judging by [this](https://github.com/ggml-org/llama.cpp/blob/42a0afd59431815585ef8daa3277f9206b235531/tools/server/server.cpp#L329-L330) both SIGTERM and SIGINT are handled the same. Maybe the behaviour was different before.
