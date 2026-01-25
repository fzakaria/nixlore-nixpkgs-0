From: "Lcchy" <Lcchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/authelia: add minimal working example for settings
Date: Sun, 25 Jan 2026 16:02:01 +0000
Message-ID: <476201.c3796870076@nixpkgs.nixlore.dev>
In-Reply-To: <476201@nixpkgs.nixlore.dev>
References: <476201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476201#issuecomment-3796870076
X-GitHub-Login: Lcchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the proposed example configuration would need to be updated because of some changes in Authelia?

When I run it I get:
```
Jan 25 15:45:12 authelia-main-pre-start[1143741]:          - session: option 'domain' is deprecated in v4.38.0 and has been replaced by a multi-domain configuration: this has automatically been mapped for you but you will need to adjust your configuration to remove this message and receive the latest messages
```

The session needs to be configured like so I believe:

```
      session = {
        name = "authelia_session";
        secret = "YOUR_SESSION_SECRET"; # Use secrets management for production
        cookies = [
          {
            domain = "example.com";
            authelia_url = "https://example.com/authelia";
          }
        ];
      };
```

ref: https://www.authelia.com/configuration/session/introduction/
