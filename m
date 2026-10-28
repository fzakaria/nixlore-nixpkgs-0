From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart_1_0: init at 1.0.0
Date: Wed, 28 Oct 2026 01:27:12 +0000
Message-ID: <579380.rc4396010249@nixpkgs.nixlore.dev>
In-Reply-To: <579380.patch.82369a4d8c3c@nixpkgs.nixlore.dev>
References: <579380@nixpkgs.nixlore.dev> <579380.patch.82369a4d8c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579380#discussion_r4396010249
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_1_0/webui.nix b/pkgs/by-name/st/stalwart_1_0/webui.nix
> @@ -0,0 +1,69 @@
> [...]
> +  npmDepsHash = "sha256-OUnppxKgBmTmzwc4VKuzcYQR7K3aLE3hTbl3zEPyr9Q=";
> +  __structuredAttrs = true;
> +
> +  env = {
> +    # https://github.com/stalwartlabs/webui/tree/main#environment-variables
> +    # https://github.com/stalwartlabs/webui/blob/main/.env.development
> +    VITE_API_BASE_URL = "";
> +    VITE_OAUTH_CLIENT_ID = "stalwart-webui";

Oh one more thing, this line should be dropped, otherwise the it's used instead of being dynamically populated by the server (documented here https://github.com/stalwartlabs/webui/tree/main#oauth-client-id): https://github.com/stalwartlabs/webui/blob/d87912c39bfab3f9814268fff137625ba90ee6d4/src/lib/oauthClientId.ts#L25
