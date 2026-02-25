From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Feb 2026 09:05:59 +0000
Message-ID: <446307.c3957816852@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3957816852
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd really like to stick to `lib.types.path` because we are doing some extra work (like automatically enrolling to the online console) which would make it more complex to do if we also need to support any type of `LocalCredential` variables (if I'm understanding your use case correctly 👀 )

You can use `${CREDENTIALS_DIRECTORY}/name-of-cred` to get the path to the credential. My issue is just that `lib.types.path` forces absolute paths, which won't work with the `CREDENTIALS_DIRECTORY` environment variable.
