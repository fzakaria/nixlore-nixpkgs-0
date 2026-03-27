From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Fri, 27 Mar 2026 05:52:05 +0000
Message-ID: <496820.c4140370671@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4140370671
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange I don't know why you downvoted my comment. I've asked [on NixOS Discourse](https://discourse.nixos.org/t/dynamicuser-and-socket-permission/76442) about dynamic users and openbao, and it seems like there is no way to simultaneously fulfill these 3 conditions:

1. `DynamicUser = true`
2. `RuntimeDirectoryMode` ends with a `0`
3. Caddy reverse proxies to `openbao` on a Unix socket in the group `openbao`

For this reason I believe an optional `DynamicUser = false` setting is necessary here.
