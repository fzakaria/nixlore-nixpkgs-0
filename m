From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 18:32:01 +0000
Message-ID: <448763.rc2442547027@nixpkgs.nixlore.dev>
In-Reply-To: <448763.patch.a78dc8d25177@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.patch.a78dc8d25177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442547027
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -84,8 +84,8 @@ in
>        description = "Dynamic DNS client for Porkbun";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      script = "${cfg.package}/bin/oink -c ${oinkConfig}";
>        serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/oink -c ${oinkConfig}";

`lib.getExe`?
