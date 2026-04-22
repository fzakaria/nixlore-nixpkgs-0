From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 22 Apr 2026 13:07:43 +0000
Message-ID: <487367.rc3124151478@nixpkgs.nixlore.dev>
In-Reply-To: <487367.rc2983202842@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.rc2983202842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3124151478
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -180,6 +182,190 @@ in
> [...]
> +
> +              debug.anonymizeLogs = mkOption {
> +                type = bool;
> +                default = false;
> +                description = "Anonymize sensitive information in logs.";
> +              };
> +
> +              extraEnvironment = mkOption {

I'venow replaced them with the existing extraEnvironment (freeform attrsOf str) for NB_* env vars and config (freeform JSON) for config.json overrides. Removed just under 200 lines in the process :) hope this is more RFC 42 compliant!
