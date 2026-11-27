From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keyguard: 2.3.4 -> 3.10.0
Date: Fri, 27 Nov 2026 15:13:56 +0000
Message-ID: <594072.rc4721028232@nixpkgs.nixlore.dev>
In-Reply-To: <594072.patch.2e6c93db5c66@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev> <594072.patch.2e6c93db5c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072#discussion_r4721028232
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
> @@ -1,64 +1,174 @@
> [...]
> +  # upstream file exactly.
> +  aotPrebuildBlock = lib.concatStringsSep "\n" [
> +    "                if (!hostPlatform.isWindows) {"
> +    "                    aot {"
> +    "                        mode = AotMode.AppCdsPrebuild"
> +    "                    }"
> +    "                }"
> +  ];

That is complex enough that I think a patch would be better here.
