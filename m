From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgbackrest: 2.55.1 -> 2.56.0
Date: Wed, 17 Sep 2025 15:48:42 +0000
Message-ID: <443717.c3303614370@nixpkgs.nixlore.dev>
In-Reply-To: <443717@nixpkgs.nixlore.dev>
References: <443717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443717#issuecomment-3303614370
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the `restore` command will always run with a different user with the current setup of permissions. That means we essentially want a different lock directory for this command only.

`pgbackrest` supports command specific configuration options, for example like this:

```
[global:restore]
lock-path = /tmp/pgbackrest-restore
```

The only problem - I have not implemented command specific config options for the nixos module, yet. So I guess I will have to do that. :D
