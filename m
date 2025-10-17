From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/komga: Fails to resolve DNS inside service
Date: Fri, 17 Oct 2025 03:27:43 +0000
Message-ID: <452799.c3413680577@nixpkgs.nixlore.dev>
In-Reply-To: <452799@nixpkgs.nixlore.dev>
References: <452799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452799#issuecomment-3413680577
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, @blackxored this is my spring boot config snippet, which resolves and further complicating things that url is a tailscale CNAME that has both A and AAAA records.
I run a [pretty stock](https://frodux.dev/Frodux/nixos/src/branch/main/services/komga.nix) komga deploy. so I'm not quite sure what's different between yours and mine.
```yaml
spring:
  security:
    oauth2:
      client:
        provider:
          authentik:
            issuer-uri: https://auth.infra.frodux.in/application/o/komga/
        registration:
          authentik:
            client-name: Authentik
            provider: authentik
            client-id: <A-CLIENT-ID>
            client-secret: <A-SECRET>
            scope:
              - openid
              - email
              - profile
            authorization-grant-type: authorization_code
```
