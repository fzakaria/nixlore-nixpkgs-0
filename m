From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Sat, 28 Feb 2026 09:00:04 +0000
Message-ID: <494870.rc2867263939@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r2867263939
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,164 @@
> [...]
> +          ${
> +            if backup.web.serverPassword != null then
> +              "export KOPIA_SERVER_PASSWORD=${lib.escapeShellArg backup.web.serverPassword}"
> +            else
> +              ''export KOPIA_SERVER_PASSWORD="$(cat ${lib.escapeShellArg backup.web.serverPasswordFile})"''
> +          }
> +
> +          exec ${kopiaExe} server start ${tlsArgs} --address ${lib.escapeShellArg backup.web.address}

Should this scenario would break the startup script? If I already wrap them with escapeShellArg, escapeShellArgs would wrap string with ' notation in my experience?
