From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Sat, 27 Dec 2025 04:58:25 +0000
Message-ID: <473065.rc2648875434@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2639115622@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2639115622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2648875434
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
> @@ -48,7 +48,7 @@ in
>            healthCheckTimeout = 60;
>            models = {
>              "some-model" = {
> -              cmd = "$\{llama-server\} --port ''\${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
> +              cmd = "''\${llama-server} --port ''\${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";

> Oh fuck me. This is not Nix code, this is Nix code within a string within Nix code. I hadn't seen that because GitHub doesn't show enough context to see the start of the string. So you're right, this is an indented string and my comment is void

Good, I'm back home, I'll fix this tomorrow.
