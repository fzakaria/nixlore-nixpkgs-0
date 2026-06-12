From: "d18g" <d18g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Fri, 12 Jun 2026 13:33:38 +0000
Message-ID: <531031.c4691742831@nixpkgs.nixlore.dev>
In-Reply-To: <531031@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#issuecomment-4691742831
X-GitHub-Login: d18g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built the NixOS docs, and it can be seen that now the submodule's options **under** `services.misskey.reverseProxy.webserver` now have declaration information, for example `services.misskey.reverseProxy.webserver.caddy.extraConfig`.
It is the only current use of `submodule` inside an `attrTag` in the nixos.
The location information is incorrect because of unnecessary `import` used in those definitions :shrug: .
After removing that import, and using `importApply` in another submodule all those options get the correct information.
