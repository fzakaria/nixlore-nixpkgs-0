From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonshine: Use upstream service definition
Date: Tue, 03 Nov 2026 14:41:27 +0000
Message-ID: <582705.rc4456177493@nixpkgs.nixlore.dev>
In-Reply-To: <582705.patch.707f1788c5d9@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev> <582705.patch.707f1788c5d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705#discussion_r4456177493
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -152,27 +146,17 @@ in
> [...]
> -          "char-nvidia rw"
> -          "char-nvidia-uvm rw"
> +    systemd = {
> +      packages = [ cfg.package ];
> +
> +      services."moonshine@${cfg.user}" = {
> +        overrideStrategy = "asDropin";
> +        wantedBy = [ "default.target" ];

Significant changes to the module are:

- `WantedBy=multi-user.target` -> `WantedBy=default.target`
  - Technically unnecessary, but upstream uses `default.target`, and that's the target intended to be used for this use case.
- `After=network.target` -> `After=`
  - I think this dependency makes sense, but is in practice not necessary (since `network.target` comes before `default.target`). If we want to add this dependency, we should add it upstream, so that other distro's users can benefit too.
