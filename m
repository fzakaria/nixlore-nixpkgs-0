From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/treewide: use security.pam.pam_unixModulePath everywhere
Date: Fri, 26 Jun 2026 08:50:53 +0000
Message-ID: <535402.rc3480247674@nixpkgs.nixlore.dev>
In-Reply-To: <535402.patch.557ffb2ffaa1@nixpkgs.nixlore.dev>
References: <535402@nixpkgs.nixlore.dev> <535402.patch.557ffb2ffaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535402#discussion_r3480247674
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -567,17 +567,17 @@ in
> [...]
>            password = utils.pam.autoOrderRules [
>              {
>                name = "unix";
>                control = "requisite";
> -              modulePath = "${config.security.pam.package}/lib/security/pam_unix.so";
> +              modulePath = config.security.pam.pam_unixModulePath;
>                settings.nullok = true;
> -              settings.yescrypt = true;

Hmm, surely this is supported by default anyway?
