From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/open-webui: set HOME to allow eg: chromadb to download embedding models
Date: Sun, 30 Aug 2026 11:45:50 +0000
Message-ID: <557729.rc3889273251@nixpkgs.nixlore.dev>
In-Reply-To: <557729.patch.6ea6d6993b9d@nixpkgs.nixlore.dev>
References: <557729@nixpkgs.nixlore.dev> <557729.patch.6ea6d6993b9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557729#discussion_r3889273251
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
> @@ -116,6 +116,9 @@ in
>  
>        serviceConfig = {
>          ExecStart = "${lib.getExe cfg.package} serve --host \"${cfg.host}\" --port ${toString cfg.port}";
> +        Environment = [
> +          "HOME=${cfg.stateDir}"
> +        ];

I have not tested this change directly (see comment above), but assuming this is the correct syntax for setting home to cfg.stateDir I expect this to fix the issue.

See also https://github.com/NixOS/nixpkgs/issues/411914#issuecomment-5468438398
