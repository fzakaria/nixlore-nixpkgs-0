From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.chromium: add nativeMessagingHosts.packages
Date: Sat, 14 Nov 2026 02:24:36 +0000
Message-ID: <569037.rc4570912324@nixpkgs.nixlore.dev>
In-Reply-To: <569037.patch.b4b59b23cee9@nixpkgs.nixlore.dev>
References: <569037@nixpkgs.nixlore.dev> <569037.patch.b4b59b23cee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569037#discussion_r4570912324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -8,6 +8,30 @@
> [...]
> +    packages: path:
> +    pkgs.linkFarm "native-messaging-hosts" (
> +      lib.concatMap (
> +        pkg:
> +        let
> +          hostDir = "${pkg}${path}";
> +        in
> +        if builtins.pathExists hostDir then

I think this is IFD, right? then we should do this in shell alone...
