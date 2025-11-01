From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: warn about legacy runtime directory when necessary
Date: Sat, 01 Nov 2025 12:46:39 +0000
Message-ID: <457355.rc2483710793@nixpkgs.nixlore.dev>
In-Reply-To: <457355.patch.5dce07242bb3@nixpkgs.nixlore.dev>
References: <457355@nixpkgs.nixlore.dev> <457355.patch.5dce07242bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457355#discussion_r2483710793
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -269,9 +269,7 @@ in
>    };
> 
>    config = lib.mkIf (enabledInstances != { }) {
> -    warnings = [
> -      "RuntimeDirectory is going to be migrated from `anubis` to `anubis/anubis-<instance name>`, update BIND and METRICS_BIND to ${runtimeDirectoryPrefix "<instance name>"} if using unix sockets"
> -    ];
> +    warnings = lib.optional useLegacyRuntimeDirectory ''Anubis service: runtime directory  is going to be migrated from "anubis" to "anubis/anubis-<name>", update services.anubis.instances.<name>.BIND to "${runtimeDirectoryPrefix "<name>"}anubis.sock" and services.anubis.instances.<name>.METRICS_BIND to "${runtimeDirectoryPrefix "<name>"}anubis-metrics.sock" (note: if <name> is "", use the prefix "/run/anubis/anubis")'';

```suggestion
    warnings = lib.optional useLegacyRuntimeDirectory ''Anubis service: runtime directory  is going to be migrated from "anubis" to "anubis/anubis-<name>". Update services.anubis.instances.<name>.BIND to "${runtimeDirectoryPrefix "<name>"}anubis.sock" and services.anubis.instances.<name>.METRICS_BIND to "${runtimeDirectoryPrefix "<name>"}anubis-metrics.sock". (Note: if <name> is "", use the prefix "/run/anubis/anubis".)'';
```
