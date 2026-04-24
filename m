From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmptrapd: init
Date: Fri, 24 Apr 2026 12:13:15 +0000
Message-ID: <513066.rc3137589047@nixpkgs.nixlore.dev>
In-Reply-To: <513066.patch.1713d6eab722@nixpkgs.nixlore.dev>
References: <513066@nixpkgs.nixlore.dev> <513066.patch.1713d6eab722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513066#discussion_r3137589047
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmptrapd.nix b/nixos/modules/services/monitoring/snmptrapd.nix
> @@ -0,0 +1,97 @@
> [...]
> +      description = ''
> +        The contents of the snmptrapd.conf. If the {option}`configFile` option
> +        is set, this value will be ignored.
> +
> +        Note that the contents of this option will be added to the Nix
> +        store as world-readable plain text, {option}`configFile` can be used in
> +        addition to a secret management tool to protect sensitive data, such as
> +        SNMPv3 authentication and privacy credentials.

The `configText` option says it will be ignored when `{option}`configFile`` is set, but in this module `configFile` defaults to a file generated from `configText`. Consider clarifying the wording (e.g. “if `configFile` is explicitly set”) to avoid confusion, especially around handling secrets.
