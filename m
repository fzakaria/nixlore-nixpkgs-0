From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lk-jwt-service: LIVEKIT_FULL_ACCESS_HOMESERVERS environment variable must be set to the homeserver(s) you intend to serve
Date: Fri, 04 Dec 2026 17:34:01 +0000
Message-ID: <597583.c7419128867@nixpkgs.nixlore.dev>
In-Reply-To: <597583@nixpkgs.nixlore.dev>
References: <597583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597583#issuecomment-7419128867
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently use the following as an workaround:
```nix
# Fix for missing environment variable (needs PR)
systemd.services.lk-jwt-service.environment = {
  LIVEKIT_FULL_ACCESS_HOMESERVERS = config.my.synapse.domain;
};
```
