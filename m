From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Wed, 24 Dec 2025 12:18:35 +0000
Message-ID: <440052.rc2645576348@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2645576348
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
> @@ -0,0 +1,216 @@
> [...]
> +          User = cfg.user;
> +          WorkingDirectory = "%S/concourse-web";
> +          StateDirectory = "concourse-web";
> +          StateDirectoryMode = "0700";
> +          UMask = "0007";
> +          ConfigurationDirectory = "concourse-web";
> +          EnvironmentFile = cfg.environmentFile;
> +          ExecStart = "${cfg.package}/bin/concourse web ${builtins.concatStringsSep " " cfg.args}";

use `lib.getExec`
