From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 16:21:25 +0000
Message-ID: <446307.rc2701258657@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701258657
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -5,26 +5,51 @@
> [...]
> +      "services"
> +      "crowdsec"
> +      "localConfig"
> +    ] "Please move options from `services.crowdsec.localConfig` to `services.crowdsec.settings`.")
> +
> +    (lib.mkChangedOptionModule
> +      [ "services" "crowdsec" "enrollKeyFile" ]
> +      [ "services" "crowdsec" "settings" "console" "tokenFile" ]

The [doc](https://docs.crowdsec.net/docs/next/cscli/cscli_console_enroll#synopsis) calls the token "enroll-key". Wouldn't it be better to keep it `console.enrollKeyFile`?
