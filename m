From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 06 Nov 2026 08:04:27 +0000
Message-ID: <579760.rc4490295295@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4425119765@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4425119765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4490295295
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -207,6 +421,22 @@ let
> [...]
>  
> +  /**
> +    A service script that records the user and group it actually runs as, next
> +    to its pid, then sleeps forever. Used by the identity integration test;
> +    `${sharedDir}` must be writable by the service's user. The pid file is
> +    written last, marking the identity as recorded.
> +  */
> +  identitySvc = writeShellScript "${namePrefix}-identity-svc" ''

I would assume you would hook it up with something exposed in the userborn module as readOnly. But I am not sure the exact idea on how to implement this without over complicating it. 😆
