From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprwhspr-rs: init at 0.3.20
Date: Fri, 13 Feb 2026 10:14:02 +0000
Message-ID: <486473.rc2803418881@nixpkgs.nixlore.dev>
In-Reply-To: <486473.rc2803402400@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev> <486473.rc2803402400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473#discussion_r2803418881
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hyprwhspr-rs.nix b/nixos/modules/services/misc/hyprwhspr-rs.nix
> @@ -0,0 +1,47 @@
> [...]
> +      ];
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

Because its a file, not individual credentials.

I prefer it being a single file option because you will never use both Groq and Gemini for transcription at the same time, its one or the other.
