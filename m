From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: tell the difference with the full package
Date: Mon, 17 Aug 2026 22:34:32 +0000
Message-ID: <553380.c5321038737@nixpkgs.nixlore.dev>
In-Reply-To: <553380@nixpkgs.nixlore.dev>
References: <553380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553380#issuecomment-5321038737
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, i changed this, which seems to fix the features of the full package

```diff
-  buildFeatures = lib.optional withAtom [ "atom" ] ++ lib.optional withJsonFeed [ "json-feed" ];
+  buildFeatures = lib.optional withAtom "atom" ++ lib.optional withJsonFeed "json-feed";
```

because

```nix
lib.optional true ["foo"] ++ lib.optional true ["bar"]
# gives
[
  [ "foo" ]
  [ "bar" ]
]
```

whereas

```nix
lib.optional true "foo" ++ lib.optional true "bar"
# gives
[
  "foo"
  "bar"
]
```
