From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-messages: init at 0.10.0; nixos/lasuite-messages: init
Date: Sat, 03 Oct 2026 15:42:36 +0000
Message-ID: <569727.rc4173774727@nixpkgs.nixlore.dev>
In-Reply-To: <569727.patch.e4187c3213cc@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev> <569727.patch.e4187c3213cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727#discussion_r4173774727
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmap-email/default.nix b/pkgs/development/python-modules/jmap-email/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "jmap_email"
> +  ];
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=^${finalAttrs.pname}" ];

jmap-email tags are of the form `jmap-email-$ver`, I think it should be `^${finalAttrs.pname}-(.*)`, can you confirm that `nix-update --test` works on it?
