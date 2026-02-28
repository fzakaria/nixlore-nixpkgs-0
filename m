From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 17:53:49 +0000
Message-ID: <478109.rc2867708539@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867530576@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867530576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867708539
X-GitHub-Login: jfly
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

@kmein, @ma27 is correct. The suid limitation ultimately comes from the nix sandbox, *not* from systemd-nspawn: https://github.com/NixOS/nix/blob/0acd0566e85e4597269482824711bcde7b518600/src/libstore/unix/build/linux-derivation-builder.cc#L66
