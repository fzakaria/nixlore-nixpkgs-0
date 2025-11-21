From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: declarative `add_header` management for nginx
Date: Fri, 21 Nov 2025 14:03:01 +0000
Message-ID: <454918.c3563154252@nixpkgs.nixlore.dev>
In-Reply-To: <454918@nixpkgs.nixlore.dev>
References: <454918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454918#issuecomment-3563154252
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I just found `add_header_inherit  merge;` on https://nginx.org/en/docs/http/ngx_http_headers_module.html#add_header_inherit which is available in 1.29.3 (neither 25.05 nor unstable so far; see https://github.com/NixOS/nixpkgs/pull/456554) which sounds like it would solve the inheritance issues partly, if you put it in `services.nginx.commonHttpConfig`.

Edit: I tested it and it works (location block with additional add_header directive) with this config:
```nix
{ pkgs, ... }:
{
	services.nginx = {
		enable = true;

		package = pkgs.nginxMainline.overrideAttrs (prev: rec {
			version = "1.29.3";

			src = pkgs.fetchurl {
				url = "https://nginx.org/download/nginx-${version}.tar.gz";
				hash = "sha256-m+/M7RLuCcL04Thdfo4hyR8aWmOxlvePiXwtBEuMkxI=";
			};
		});

		commonHttpConfig = ''
			map $scheme $hsts_header {
				https "max-age=31536000; includeSubdomains; preload";
			}
			
			add_header Strict-Transport-Security $hsts_header always;
			add_header_inherit merge;
		'';
	};
}
```
