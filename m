From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-csp-collector: init at 0.0.16-unstable-2025-10-10
Date: Sun, 26 Oct 2025 21:46:37 +0000
Message-ID: <455610.rc2464125058@nixpkgs.nixlore.dev>
In-Reply-To: <455610.rc2463902188@nixpkgs.nixlore.dev>
References: <455610@nixpkgs.nixlore.dev> <455610.rc2463902188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455610#discussion_r2464125058
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/go-csp-collector.nix b/nixos/modules/services/monitoring/go-csp-collector.nix
> @@ -0,0 +1,140 @@
> [...]
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${getExe cfg.package} ${settingsToArgs cfg.settings}";
> +        Restart = "always";
> +        RestartSec = 5;
> +        DynamicUser = true;
> +        PrivateDevices = true;

~~main reason is we are generating exec start script based on user config so we can’t rely on the [hard coded](https://github.com/jacobbednarz/go-csp-collector/blob/a0cf22ac6d1f5c8972bf53671ba174767d2adcd5/init/go-csp-collector.service#L9) one provided upstream~~

~~*unless we add some weird override + string replacement at package build time~~

edit: hold on iirc systemd configs provided the nixos module with conflicting keys will take precedence over the package level systemd unit file if set it to a list with empty string at the beginning?
