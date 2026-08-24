From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 24 Aug 2026 12:54:43 +0000
Message-ID: <487367.c5395479356@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5395479356
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also submitted this idea: https://github.com/netbirdio/netbird/discussions/7290 

This simple patch exposes dex's connectors config for pre-population of an oidc provider. The management server currently supports this option. If we want, we could apply this patch to add this bit of declarative config in nixos. With this, my config is:

```nix
services.netbird.server = {
  domain = site.services.netbird;

  dashboard = {
    enable = true;
    package = inputs.nixos-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.netbird-dashboard;
    enableNginx = true;
    managementServer = "https://${config.services.netbird.server.domain}";
    settings = {
      AUTH_AUTHORITY = "https://${config.services.netbird.server.domain}/oauth2";
      AUTH_CLIENT_ID = "netbird-dashboard";
      AUTH_AUDIENCE = "netbird-dashboard";
      AUTH_SUPPORTED_SCOPES = "openid profile email groups";
      AUTH_REDIRECT_URI = "/nb-auth";
      AUTH_SILENT_REDIRECT_URI = "/nb-silent-auth";
      USE_AUTH0 = "false";
    };
  };

  combined = {
    enable = true;
    package =
      inputs.nixpkgs-netbird-combined.legacyPackages.${pkgs.stdenv.hostPlatform.system}.netbird-combined.overrideAttrs
        (old: {
          patches = (old.patches or [ ]) ++ [ ./auth-dex-config.patch ];
        });

    settings.server = {
      listenAddress = ":${toString port}";
      # port is required
      exposedAddress = "https://${site.services.netbird}:443";
      authSecret._secret = config.age.secrets.netbird-relay-auth-secret.path;
      disableAnonymousMetrics = false;
      disableGeoliteUpdate = false;
      auth = {
        issuer = "https://${config.services.netbird.server.domain}/oauth2";
        localAuthDisabled = true;
        signKeyRefreshEnabled = true;
        dashboardRedirectURIs = [
          "https://${config.services.netbird.server.domain}/nb-auth"
          "https://${config.services.netbird.server.domain}/nb-silent-auth"
        ];
        # openssl rand -base64 32
        sessionCookieEncryptionKey._secret = config.age.secrets.netbird-cookie-key.path;

        staticConnectors = [
          {
            type = "oidc";
            id = "robins";
            name = "Robins";
            config = {
              issuer = "https://${site.services.kanidm}/oauth2/openid/netbird";
              clientID = "netbird";
              clientSecret._secret = config.age.secrets.netbird-oauth-secret.path;
              redirectURI = "https://${config.services.netbird.server.domain}/oauth2/callback";
              scopes = [
                "openid"
                "profile"
                "email"
                "groups"
              ];
            };
          }
        ];
      };
```

We could probably make this a bit more user friendly too, by pre-configuring dashboard.
