From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: fix nginx syntax error
Date: Sat, 27 Sep 2025 13:27:01 +0000
Message-ID: <444037.c3341711472@nixpkgs.nixlore.dev>
In-Reply-To: <444037@nixpkgs.nixlore.dev>
References: <444037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444037#issuecomment-3341711472
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This configuration option is seemingly only support by openresty and not nginx itself. I'm at least unable to find anything about it being support, except for an nginx-plus module.

I was surprised by this as well when it was introduced in #419765 . If I understand correctly, https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L774 loads all modules, which includes the 'moreheaders' module from openresty via https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/http/nginx/modules.nix#L471
