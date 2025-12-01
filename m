From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foks-server: init at 0.1.5
Date: Mon, 01 Dec 2025 16:41:06 +0000
Message-ID: <426432.c3597614368@nixpkgs.nixlore.dev>
In-Reply-To: <426432@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432#issuecomment-3597614368
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is currently duplication between foks and foks-server that might complicate updates.
> 
> two potential solutions:
> 
>     * refactor common bits (src, vendoredHash, overrides) while keeping packages separate.
> 
>     * merge them into a single package (assuming build times are fast, but checking closure size impact).
> 
> 
> happy to defer to the maintainer on the best approach.

My gut feeling is that the packages should be separate as there are many users who are going to want just the client component and not the server. Adding the server requirements into the build adds quite a bit of additional package build time and dependencies that I do not think would be expected by the users.

So for the refactoring of common bits, what is the best path forward? Attempt to move the fetch components into a single shared `versions.nix`? I do see other packages (such as Zabbix) that do split them into `package.server` attributes.
