From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/eval: reduce closure size
Date: Thu, 07 Aug 2025 15:36:24 +0000
Message-ID: <431769.rc2260708700@nixpkgs.nixlore.dev>
In-Reply-To: <431769.patch.75f40a150c9d@nixpkgs.nixlore.dev>
References: <431769@nixpkgs.nixlore.dev> <431769.patch.75f40a150c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431769#discussion_r2260708700
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -160,14 +158,14 @@ let
> [...]
>          (
>            while true; do
> -            availMemory=$(free -b | grep Mem | awk '{print $7}')
> -            freeSwap=$(free -b | grep Swap | awk '{print $4}')
> -            echo "Available memory: $(( availMemory / 1024 / 1024 )) MiB, free swap: $(( freeSwap / 1024 / 1024 )) MiB"
> +            availMemory=$(free -m | grep Mem | awk '{print $7}')
> +            freeSwap=$(free -m | grep Swap | awk '{print $4}')
> +            echo "Available memory: $(( availMemory )) MiB, free swap: $(( freeSwap )) MiB"

The -m flag is in mebibytes
