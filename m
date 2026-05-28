From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosModules.openems: init at 2026.5.0
Date: Thu, 28 May 2026 18:37:34 +0000
Message-ID: <525265.rc3319948081@nixpkgs.nixlore.dev>
In-Reply-To: <525265.patch.4436389339c2@nixpkgs.nixlore.dev>
References: <525265@nixpkgs.nixlore.dev> <525265.patch.4436389339c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525265#discussion_r3319948081
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openems.nix b/nixos/tests/openems.nix
> @@ -0,0 +1,75 @@
> [...]
> +    config_json = backend.succeed("curl -u admin:admin http://localhost:${toString backend_felix_port}/system/console/status-Configurations.json")
> +    assert "port = ${toString backend_edge_port}" in config_json
> +    assert "port = ${toString backend_ui_port}" in config_json
> +
> +    # Configure authentication service provider for edge nodes
> +    backend.succeed("curl --verbose -u admin:admin --fail -d 'apply=true' -d 'pid=Metadata.Dummy' -d 'propertylist=edgeIdMax,edgeIdTemplate' -d 'edgeIdMax=1' -d 'edgeIdTemplate=edge%25d' http://localhost:${toString backend_felix_port}/system/console/configMgr/Metadata.Dummy")
> +
> +    backend.wait_for_console_text("\[Edge\.Manager\] Starting websocket server")

note: It would be nice to be able to wait with a timeout, but with a timeout (and the 1 s sleep between retries), it often misses the console text when it does appear.
Is there a better alternative?
