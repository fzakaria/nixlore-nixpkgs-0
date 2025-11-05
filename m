From: "poeschel" <poeschel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deye-dummycloud: init at c36009e
Date: Wed, 05 Nov 2025 21:58:53 +0000
Message-ID: <458603.rc2496320137@nixpkgs.nixlore.dev>
In-Reply-To: <458603.rc2494708330@nixpkgs.nixlore.dev>
References: <458603@nixpkgs.nixlore.dev> <458603.rc2494708330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458603#discussion_r2496320137
X-GitHub-Login: poeschel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/deye-dummycloud.nix b/nixos/modules/services/home-automation/deye-dummycloud.nix
> @@ -0,0 +1,58 @@
> [...]
> +    systemd.services.deye-dummycloud = {
> +      description = "Dummycloud server for DEYE microinverters and bridge to mqtt";
> +      wants = [ "network.target" ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        WorkingDirectory = "${pkgs.deye-dummycloud}/lib/node_modules/deye-dummycloud";
> +        ExecStart = "${pkgs.nodejs}/bin/node app.js";

Feels weird, but this is how it is. ;-) There is just no `bin` after build.
