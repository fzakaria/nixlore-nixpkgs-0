From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.icloud3: init at 3.7.7
Date: Fri, 06 Nov 2026 13:23:05 +0000
Message-ID: <582910.rc4492858426@nixpkgs.nixlore.dev>
In-Reply-To: <582910.rc4492589569@nixpkgs.nixlore.dev>
References: <582910@nixpkgs.nixlore.dev> <582910.rc4492589569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582910#discussion_r4492858426
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/package.nix b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    fido2
> +    srp
> +  ];
> +
> +  # The config flow reads self.AppleAcct in its error path before the flow has
> +  # assigned it, so a failed Apple Account login crashes instead of reporting
> +  # the error.
> +  patches = [ ./apple-acct-error.patch ];

Upstream fixed it in 3.8.0-beta.2, gcobb321/icloud3@5579a84 (the options flow now initialises `AppleAcct`, the mixin comment there says its `__init__` is never run). 3.7.7 is the newest release and master is the only branch, so a PR would only duplicate that fix. I linked the commit in the patch header and the package comment; the patch goes away when we ship 3.8.0.
