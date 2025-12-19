From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/snmptrapd: init
Date: Fri, 19 Dec 2025 05:47:31 +0000
Message-ID: <472280.rc2633711227@nixpkgs.nixlore.dev>
In-Reply-To: <472280.patch.2b2b83d8a405@nixpkgs.nixlore.dev>
References: <472280@nixpkgs.nixlore.dev> <472280.patch.2b2b83d8a405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472280#discussion_r2633711227
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmptrapd.nix b/nixos/modules/services/monitoring/snmptrapd.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      default = configFile;
> +      defaultText = lib.literalMD "The value of {option}`configText`.";
> +      description = ''
> +        Path to the snmptrapd.conf file. This takes precedence over
> +        {option}`configText`.

The documentation references a non-existent option `configText`. This module doesn't have a `configText` option. The documentation should be updated to refer to the actual configuration options like `disableAuthorization`, `authCommunity`, and `extraConfig` that are used to build the configuration file.
```suggestion
      defaultText = lib.literalMD ''
        A generated configuration file based on
        {option}`disableAuthorization`, {option}`authCommunity`, and
        {option}`extraConfig`.
      '';
      description = ''
        Path to the snmptrapd.conf file.

        By default, this points to an automatically generated configuration
        file that is built from the options
        {option}`disableAuthorization`, {option}`authCommunity`, and
        {option}`extraConfig`.

        Set this option to use a custom snmptrapd.conf file instead of the
        generated one.
```
