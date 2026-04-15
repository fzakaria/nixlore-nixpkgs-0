From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl: 3.0.19 -> 3.0.20, 3.5.5 -> 3.5.6, 3.6.1 -> 3.6.2
Date: Wed, 15 Apr 2026 05:19:12 +0000
Message-ID: <507974.c4249433124@nixpkgs.nixlore.dev>
In-Reply-To: <507974@nixpkgs.nixlore.dev>
References: <507974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507974#issuecomment-4249433124
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 8390a9a137608411c0e3921235f12af37c9819ec `openssl_3_6: 3.6.1 -> 3.6.` broke `nodejs-slim` build in `staging`:

```
$ nix build --no-link -f. nodejs -j1
...
Failed tests:
out/Release/node /build/node-v24.14.1/test/parallel/test-tls-alert-handling.js
out/Release/node /build/node-v24.14.1/test/parallel/test-tls-junk-server.js
```
