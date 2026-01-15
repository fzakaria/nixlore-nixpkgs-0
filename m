From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Thu, 15 Jan 2026 15:05:10 +0000
Message-ID: <480103.c3755305554@nixpkgs.nixlore.dev>
In-Reply-To: <480103@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#issuecomment-3755305554
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you very much @kulczwoj , that's an impressive change. I totally see the advantage of having an auto-updatable version deployed to the home.  From my perspective, not having auto-updates is also an advantage and I would actually like my programs not to modify themselves. It would be great if we could keep a version around, that maintains that behaviour and is read-only. Otherwise the PixInsight related changes look good to me.


Sure. I can add `passthru.immutable` (or `passthru.readOnly`) that will have 

```nix
      extraBwrapArgs = [
        ''--ro-bind "${pixinsight}"/opt /opt''
      ];
```

and no `extraBwrapArgs`, so it will directly bind-mount as read-only unwrapped installation files from nix store to `/opt`. So this will be a fully-working read-only variant.
