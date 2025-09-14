From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Sun, 14 Sep 2025 11:04:29 +0000
Message-ID: <437667.rc2347259692@nixpkgs.nixlore.dev>
In-Reply-To: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2347259692
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/anubis.nix b/nixos/tests/anubis.nix
> @@ -1,4 +1,36 @@
>  { lib, ... }:
> +let
> +  legacyBotPolicyJSON = ''

https://github.com/NixOS/nixpkgs/pull/401622/files#diff-c2f3a75c8f69a2f02f5a4edfe7a6d371f6a30e5037b9c0ec89783e4466247231R16 added a dependency to `data/botPolicies.json` from Anubis sources.  
This file was removed in https://github.com/TecharoHQ/anubis/commit/7c80c23e901657ff5885c6007613f65659ab9a9f, for now it's simpler to inline it.

Note for maintainers: Anubis 1.22 still supports the JSON format but the recommended format is YAML now, I'm not sure this is supported by the NixOS service.
