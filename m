From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] netbird-dashboard: 2.9.0 -> 2.17.0
Date: Mon, 29 Sep 2025 22:24:27 +0000
Message-ID: <446533.c3349256554@nixpkgs.nixlore.dev>
In-Reply-To: <446533@nixpkgs.nixlore.dev>
References: <446533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446533#issuecomment-3349256554
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/netbirdio/dashboard/releases/tag/v2.12.0, NetBird Management [v0.43.2](https://github.com/netbirdio/netbird/releases/tag/v0.43.2) or higher is required; stable is on 0.43.3 currently, so we *should* be OK. (I see no other mentions of required minimum versions in their release notes.)

But I just tried setting it up, and it doesn't seem to work (I get `netbird-mgmt[26832]: Error: failed to initialize database: illegal base64 data at input byte 4` in logs, and `Service not found: netbird` on the website). Perhaps I misconfigured? I used:
```
netbird = {
        server = {
          enable = true;
          domain = "localhost";
          dashboard = {
            enable = true;
            enableNginx = true;
            settings = {
              AUTH_AUTHORITY = "https://REDACTED.us.auth0.com";
              AUTH_CLIENT_ID = mkForce "REDACTED";
              AUTH_CLIENT_SECRET = mkForce "REDACTED";
            };
          };
          management = {
            enable = true;
            oidcConfigEndpoint = "https://REDACTED.us.auth0.com/.well-known/openid-configuration";
            turnDomain = "localhost";
          };
        };
      };
```
