From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 04 Feb 2026 16:30:23 +0000
Message-ID: <425872.c3848463322@nixpkgs.nixlore.dev>
In-Reply-To: <425872@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#issuecomment-3848463322
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module works for me with the one change mentioned above: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2762105882

The derivation seems to work for v1.18.5, with one minor change:

```diff
-      sed -i "s/version: 'v.*'/version: 'v${version}'/" src/main/resources/application.yaml
+      substituteInPlace src/main/resources/application.yaml \
+        --replace-fail "version: 'development'" "version: 'v${version}'"
```
