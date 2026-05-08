From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: rework premium
Date: Fri, 08 May 2026 18:21:13 +0000
Message-ID: <518110.rc3210567010@nixpkgs.nixlore.dev>
In-Reply-To: <518110.rc3210512435@nixpkgs.nixlore.dev>
References: <518110@nixpkgs.nixlore.dev> <518110.rc3210512435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518110#discussion_r3210567010
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/prod_agw_public_key b/pkgs/by-name/am/amnezia-vpn/prod_agw_public_key
> @@ -0,0 +1,14 @@
> +-----BEGIN PUBLIC KEY-----

This is not an API key. As I understand it from the source code, these are just public keys used to encrypt API messages before sending them to the server.

The keys were exposed in this commit:
https://raw.githubusercontent.com/amnezia-vpn/amnezia-client-lite/f45d6b242c1ac635208a72914e8df76ccb3aa44c/macos-signed-build.sh

However, I don't think this is sensitive information, since the same keys can be easily extracted from the official binary using tools like `strings` and `grep`.
