From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.6.1 -> 1.6.2
Date: Wed, 13 May 2026 13:00:24 +0000
Message-ID: <519597.c4441242713@nixpkgs.nixlore.dev>
In-Reply-To: <519597@nixpkgs.nixlore.dev>
References: <519597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519597#issuecomment-4441242713
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can upgrade to this because of https://github.com/matrix-construct/tuwunel/issues/452.

The workaround of disabling `database_migrations` works, but I don't want to break some users and then ask them to configure:

```nix
services.matrix-tuwunel.settings.global = {
  database_migrations = if pkgs.matrix-tuwunel.version == "1.6.2" then false else true;
};
```

I don't think there's anything critical in this patch version, so let's wait for the next version after 1.6.2.
