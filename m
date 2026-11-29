From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: fix unconditional notification action
Date: Sun, 29 Nov 2026 14:51:56 +0000
Message-ID: <582052.rc4731861763@nixpkgs.nixlore.dev>
In-Reply-To: <582052.patch.4f7bcc3c293e@nixpkgs.nixlore.dev>
References: <582052@nixpkgs.nixlore.dev> <582052.patch.4f7bcc3c293e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582052#discussion_r4731861763
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wechat/notification-fix/default.nix b/pkgs/by-name/we/wechat/notification-fix/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      $(pkg-config --cflags --libs dbus-1) -ldl -pthread -o libwechat-notification-fix.so
> +
> +    runHook postBuild
> +  '';
> +
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  checkPhase = ''

I'm not sure if we really need a test for this?
