From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.3 -> 1.9.4
Date: Sun, 11 Oct 2026 10:36:36 +0000
Message-ID: <572632.c6108139026@nixpkgs.nixlore.dev>
In-Reply-To: <572632@nixpkgs.nixlore.dev>
References: <572632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572632#issuecomment-6108139026
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!

Changelog: https://github.com/matrix-construct/tuwunel/releases/tag/v1.9.4

Things I tested:
- Changes look good.
- I built it locally on x86-64 and ran the NixOS tests.
- I backported to 26.05 and deployed to my aarch64 server.  I tested that the server starts fine, and that NeoChat on my desktop and Element X on my phone work.

There were a bunch of warnings in the logs like the below following the upgrade, but sending and receiving messages to matrix.org accounts seems to be working.  These warnings re-appear after every restart and I assume they're caused by one of the federation related changes in this release.  But they're just warnings and everything seems to be working, so I think this is fine.

```
…
Oct 11 10:25:36 nur-apr-app2 tuwunel[795]: 2026-10-11T10:25:36.887068Z  WARN tuwunel_service::sending::sender::response: Transaction failed dest=Federation("ianm.com") chain=Remote server ianm.com responded with: [403 / M_FORBIDDEN] Federation denied with abstractbinary.org.
Oct 11 10:25:36 nur-apr-app2 tuwunel[795]: 2026-10-11T10:25:36.905110Z  WARN tuwunel_service::sending::sender::response: Transaction failed dest=Federation("universumi.fi") chain=Remote server universumi.fi responded with: [403 / M_FORBIDDEN] Federation denied with abstractbinary.org.
Oct 11 10:25:36 nur-apr-app2 tuwunel[795]: 2026-10-11T10:25:36.905471Z  WARN tuwunel_service::sending::sender::response: Transaction failed dest=Federation("9000.dev") chain=Remote server 9000.dev responded with: [403 / M_FORBIDDEN] M_FORBIDDEN: Failed to fetch signing keys: Failed to fetch federation signing-key key_id="ed25519:fBSiVS3y" origin="abstractbinary.org"
Oct 11 10:25:36 nur-apr-app2 tuwunel[795]: 2026-10-11T10:25:36.932472Z  WARN tuwunel_service::sending::sender::response: Transaction failed dest=Federation("projectsegfau.lt") chain=Remote server projectsegfau.lt responded with: [404 / M_UNRECOGNIZED] This is a mauliasproxy instance that doesn't handle anything other than federation alias queries
Oct 11 10:25:36 nur-apr-app2 tuwunel[795]: 2026-10-11T10:25:36.933571Z  WARN tuwunel_service::sending::sender::response: Transaction failed dest=Federation("lennsteenbergen.nl") chain=Remote server lennsteenbergen.nl responded with: [401 / M_UNAUTHORIZED] Destination mismatch.
…
```
