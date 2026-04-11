From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gatus: improve systemd hardening and set WorkingDirectory
Date: Sat, 11 Apr 2026 19:58:26 +0000
Message-ID: <507386.rc3068521393@nixpkgs.nixlore.dev>
In-Reply-To: <507386.patch.b229033a4f0a@nixpkgs.nixlore.dev>
References: <507386@nixpkgs.nixlore.dev> <507386.patch.b229033a4f0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507386#discussion_r3068521393
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gatus.nix b/nixos/modules/services/monitoring/gatus.nix
> @@ -115,12 +115,16 @@ in
>          Restart = "on-failure";
>          ExecStart = getExe cfg.package;
>          StateDirectory = "gatus";
> +        WorkingDirectory = "/var/lib/gatus";

Does Gatus actually write anything there? I think its pretty much stateless. Does not hurt either way though!
