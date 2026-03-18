From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mistral-vibe: 2.4.2 -> 2.5.0
Date: Wed, 18 Mar 2026 00:25:17 +0000
Message-ID: <500483.rc2950202125@nixpkgs.nixlore.dev>
In-Reply-To: <500483.patch.4176f9ee65f5@nixpkgs.nixlore.dev>
References: <500483@nixpkgs.nixlore.dev> <500483.patch.4176f9ee65f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500483#discussion_r2950202125
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines/default.nix b/pkgs/development/python-modules/outlines/default.nix
> @@ -41,26 +42,41 @@
> [...]
> +      --replace-fail \
> +        "from mistralai import (" \
> +        "from mistralai.client.models import ("
> +
> +    substituteInPlace outlines/models/mistral.py \
> +      --replace-fail \
> +        "from mistralai import UserMessage" \
> +        "from mistralai.gcp.client.models import UserMessage"

Maybe `from mistralai.client.models import UserMessage`? `.gcp` doesn't sound right.
