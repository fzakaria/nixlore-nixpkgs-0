From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.chromium: add nativeMessagingHosts.packages
Date: Mon, 16 Nov 2026 00:04:40 +0000
Message-ID: <569037.rc4580859474@nixpkgs.nixlore.dev>
In-Reply-To: <569037.rc4570912324@nixpkgs.nixlore.dev>
References: <569037@nixpkgs.nixlore.dev> <569037.rc4570912324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569037#discussion_r4580859474
X-GitHub-Login: dshatz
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

I have changed to use `buildEnv` instead. The side effect is that no other module can write to "etc/opt/chrome/native-messaging-hosts" anymore. 

The new way to do that is to do `programs.chrome.nativeMessagingHosts.packages` (same for chromium). I have updated affected modules.
