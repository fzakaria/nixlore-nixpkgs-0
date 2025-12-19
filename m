From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/snmptrapd: init
Date: Fri, 19 Dec 2025 05:47:32 +0000
Message-ID: <472280.rc2633711327@nixpkgs.nixlore.dev>
In-Reply-To: <472280.patch.2b2b83d8a405@nixpkgs.nixlore.dev>
References: <472280@nixpkgs.nixlore.dev> <472280.patch.2b2b83d8a405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472280#discussion_r2633711327
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmptrapd.nix b/nixos/modules/services/monitoring/snmptrapd.nix
> @@ -0,0 +1,144 @@
> [...]
> +        Note that using common community strings like 'public' may pose
> +        security risks. Consider using more secure and unique community
> +        strings in production environments.
> +      '';
> +      example = [
> +        "public"
> +        "private"
> +        "mySecureCommunity"

The default value for `authCommunity` includes the well-known SNMP community string `"public"` and is used to generate `authCommunity log,execute,net` directives, which grant full log/execute/network privileges to any trap carrying this community. On a host where trap handlers or forwarding are configured (via `extraConfig`), an attacker on the same network who knows this default value can send crafted SNMPv1/v2c traps with community `public` to trigger unintended actions under the daemon’s privileges. To avoid this, require explicit configuration of communities (e.g., an empty default) or use non-guessable, deployment-specific community strings and prefer SNMPv3-based mechanisms for authenticated/authorized traps.
```suggestion
      default = [ ];
      description = ''
        List of authorized SNMPv1/v2c community strings. This option is
        ignored if {option}`disableAuthorization` is set to true.

        By default, no SNMPv1/v2c communities are authorized, and traps using
        those versions will be rejected unless you explicitly configure one
        or more community strings here.

        Using common or guessable community strings such as ''public'' or
        ''private'' poses significant security risks. Always use deployment-
        specific, hard-to-guess community strings and prefer SNMPv3 where
        possible for authenticated and authorized trap handling.
      '';
      example = [
        "mySecureCommunity"
        "anotherUniqueCommunity"
```
