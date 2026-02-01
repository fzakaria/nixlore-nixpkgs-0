From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Sun, 01 Feb 2026 17:25:37 +0000
Message-ID: <485407.rc2751653712@nixpkgs.nixlore.dev>
In-Reply-To: <485407.rc2750432731@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.rc2750432731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2751653712
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  };
> +
> +  # pnpm deps differ by platform (optional deps / native bindings)
> +  pnpmDepsHash =
> +    if stdenvNoCC.hostPlatform.isDarwin then
> +      "sha256-CqtcNIxYZM9LXNuvhhSSvBPQz6gkoLA11bTybmJMc/w="
> +    else
> +      "sha256-CqtcNIxYZM9LXNuvhhSSvBPQz6gkoLA11bTybmJMc/w=";

Thanks for catching that. Didn't realize the fetcher would actually make the hash consistent now.
