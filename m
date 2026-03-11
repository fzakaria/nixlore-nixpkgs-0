From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/calibre-server: fix service argument escaping
Date: Wed, 11 Mar 2026 04:09:04 +0000
Message-ID: <498278.rc2915751520@nixpkgs.nixlore.dev>
In-Reply-To: <498278.patch.3f7f374ab324@nixpkgs.nixlore.dev>
References: <498278@nixpkgs.nixlore.dev> <498278.patch.3f7f374ab324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498278#discussion_r2915751520
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -150,7 +148,9 @@ in
>        serviceConfig = {
>          User = cfg.user;
>          Restart = "always";
> -        ExecStart = "${cfg.package}/bin/calibre-server ${lib.concatStringsSep " " cfg.libraries} ${execFlags}";

Here is the magic. Using `utils.escapeSystemdExecArgs` that allow space in argument like `libraries`
