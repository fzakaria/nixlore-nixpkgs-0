From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Sat, 24 Oct 2026 15:38:26 +0000
Message-ID: <471466.c6386125783@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-6386125783
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried out a rebased version of this PR again. On my machines only nextcloud and weird nginx config fails.

With a patch I can get `nginx.tests` work:

<pre>
diff --cc nixos/modules/services/web-servers/nginx/default.nix
index 3b6ef0bca92e,3b6ef0bca92e..7730da33003c
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@@ -35,6 -35,6 +35,9 @@@ le
            "${certs.${certName}.directory}/chain.pem";
      })
    ) cfg.virtualHosts;
++  acmeHasFallbackVirtualHosts = builtins.any (v: v.acmeFallbackHost != null) (
++    builtins.attrValues virtualHosts
++  );
    inherit (config.networking) enableIPv6;

    # Mime.types values are taken from brotli sample configuration - https://github.com/google/ngx_brotli
@@@ -1393,7 -1393,7 +1396,17 @@@ i

          skips = lib.mkOption {
            type = types.listOf types.str;
--          default = [ "default_server_flag" ];
++          default = [
++            "default_server_flag"
++          ]
++          ++ lib.optionals acmeHasFallbackVirtualHosts [
++            "try_files_is_evil_too"
++          ];
++          defaultText = lib.literalExpression ''
++            [ "default_server_flag" ] ++ lib.optionals (builtins.any (v: v.acmeFallbackHost != null) (
++              builtins.attrValues virtualHosts
++            ))
++          '';
            example = [ "version_disclosure" ];
            description = ''
              List of gixy checks to skip.
diff --cc nixos/tests/nginx.nix
index 8797da73a134,8797da73a134..ec904e61a5ae
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@@ -71,7 -71,7 +71,7 @@@

          specialisation.reloadWithErrorsSystem.configuration = {
            services.nginx.package = pkgs.nginxMainline;
--          services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".proxyPass = ";;;";
++          services.nginx.virtualHosts."!@$$(#*%".locations."~@#*$*!)".extraConfig = "foo bar;;";
          };
        };
    };
</pre>

I tried out several nixos tests where the nixos module provides the nginx config
- freescout: `unanchored regex`
- sogo: `return_bypasses_allow_deny` (however easily fixable)
- romm: `unachored_regex` + try_files
- nextcloud: try_files, `unanchored_regex`, `proxy_buffering_off`
- pixelfed: try_files, `unanchored_regex`
- wordpress: try_files
- privatebin: try_files
- greenlight: try_files
- mediawiki: try_files
- lasuite-{docs,drive}: try_files
- drupal: try_files
- limesurvey: try_files
- netbox: works
- lasuite-meet: works
- peertube: works
- invidious: works
- gotosocial: works

I think we need to do something about the try_files. However just giving it a cache could also be undesirable behavior for the user. So hmm I don't know really. Otherwise personally I'd like to get it in the 26.11 release to benefit from the security things.
