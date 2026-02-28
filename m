From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 14:42:47 +0000
Message-ID: <478109.rc2867530576@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.c4c96a76e9a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867530576
X-GitHub-Login: Ma27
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

(commenting here for better visibility since it's getting a little hard to keep track of longer reviews in GitHub) Are you sure this isn't just something that was disabled in our nspawn runner? Because e.g. with nixos-containers there is working SUID inside nspawn.
