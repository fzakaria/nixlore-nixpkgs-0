From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lorawan-connection: init at 1.3.2
Date: Tue, 17 Nov 2026 17:17:11 +0000
Message-ID: <589296.rc4603174025@nixpkgs.nixlore.dev>
In-Reply-To: <589296.rc4600273055@nixpkgs.nixlore.dev>
References: <589296@nixpkgs.nixlore.dev> <589296.rc4600273055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589296#discussion_r4603174025
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1189,9 +1189,14 @@
> [...]
> -      ps: with ps; [
> +      ps:
> +      with ps;
> +      [
>          chirpstack-api
> -      ]; # missing inputs: lorawan-connection lorawan-connection
> +        lorawan-connection
> +        lorawan-connection

chirpstack depends on lorawan[chirpstack] (python package with extra) and on lorawan (the component) which depends on lorawan the python dependency.

I don't think it's worth dealing with that. It comes in because we add transitive component dependencies.
