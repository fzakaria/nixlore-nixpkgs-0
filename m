From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gui-for-singbox: 1.23.2 -> 1.25.4
Date: Fri, 19 Jun 2026 10:35:34 +0000
Message-ID: <529168.rc3441877961@nixpkgs.nixlore.dev>
In-Reply-To: <529168.patch.2379bcf5b470@nixpkgs.nixlore.dev>
References: <529168@nixpkgs.nixlore.dev> <529168.patch.2379bcf5b470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529168#discussion_r3441877961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
> @@ -86,10 +86,11 @@ in
>  
>  buildGo126Module {
>    inherit pname version src;
> +  doCheck = false;

Why did you disable checking? If possible, disable specific failing tests and add a comment on why are they failing (e.g. requires network access which is not available in the Nix sanboxed build). It works with `doCheck = true` for me on x86_64-linux.
