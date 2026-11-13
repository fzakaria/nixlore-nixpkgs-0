From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zammad: 7.2.2 -> 7.2.3
Date: Fri, 13 Nov 2026 12:24:43 +0000
Message-ID: <587639.r5890926369@nixpkgs.nixlore.dev>
In-Reply-To: <587639@nixpkgs.nixlore.dev>
References: <587639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587639#pullrequestreview-5890926369
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the mentioned headers in the release notes:

```
proxy_set_header X-Forwarded-User "";
proxy_set_header Remote-User "";
```

I guess we already don't clear the `X-Forwarded-User` header ...

https://github.com/NixOS/nixpkgs/blob/d4f25a3e562008648d45bcf2d70bcc7422cad84e/nixos/modules/services/development/zammad.nix#L279-L288

https://github.com/NixOS/nixpkgs/blob/d4f25a3e562008648d45bcf2d70bcc7422cad84e/nixos/modules/services/web-servers/nginx/default.nix#L111-L118

But that seems like something we should add given that there probably is a reason that zammad recommends clearing that value ...
