From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Thu, 17 Sep 2026 05:40:21 +0000
Message-ID: <494870.rc4033538515@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3996865928@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3996865928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r4033538515
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,156 @@
> [...]
> +      in
> +      lib.nameValuePair "kopia-web-${name}" {
> +        description = "Kopia web UI for ${name}";
> +        requires = [ "kopia-repository-${name}.service" ];
> +        after = [ "kopia-repository-${name}.service" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";

Yes, they seems are needed. Thanks for your response.

After some research, I found we can make use of systemd(StateDirectory=, CacheDirectory=, LogsDirectory=) to handle the kopia's `KOPIA_CONFIG_PATH` `KOPIA_CACHE_DIRECTORY` `KOPIA_LOG_DIR`. And we don't needs to specify the user and group's permission by ourself, systemd would handle those permision by ourself.

> If the specified directories already exist and their owning user or group do not match the configured ones, all files and directories below the specified directories as well as the directories themselves will have their file ownership recursively changed to match what is configured.

ref: https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html
