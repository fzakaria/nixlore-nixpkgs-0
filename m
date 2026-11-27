From: "DarkGuibrine" <DarkGuibrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keyguard: 2.3.4 -> 3.10.0
Date: Fri, 27 Nov 2026 17:01:14 +0000
Message-ID: <594072.rc4721963923@nixpkgs.nixlore.dev>
In-Reply-To: <594072.rc4721028232@nixpkgs.nixlore.dev>
References: <594072@nixpkgs.nixlore.dev> <594072.rc4721028232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594072#discussion_r4721963923
X-GitHub-Login: DarkGuibrine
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

updated in [3109437](https://github.com/NixOS/nixpkgs/commit/3109437f73ba8faf7ade573dae39b7fac1297e00) — moved both edits to patches and kept just the 1-line gradle.properties change in postPatch
