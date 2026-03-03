From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 12:55:49 +0000
Message-ID: <478109.rc2878111337@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867530576@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867530576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2878111337
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -71,6 +71,14 @@ in
>      boot.isNspawnContainer = true;
>  
>      assertions = [
> +      {
> +        assertion = config.specialisation == { };

Oops, excuse my oversight! But does this still mean we want to prohibit specialisations in nspawn container tests in general?

If the limitation is the sandbox, they should work when running in interactive mode. But I assume we want consistency between sandboxed and interactive mode as much as possible?
