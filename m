From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plasticscm-client-gui
Date: Tue, 06 Jan 2026 15:47:46 +0000
Message-ID: <476860.c3715218726@nixpkgs.nixlore.dev>
In-Reply-To: <476860@nixpkgs.nixlore.dev>
References: <476860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476860#issuecomment-3715218726
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've dug further and the only files changed between the newer and older version of `plasticscm-client-gui_11.0.16.9791_amd64.deb` is `share/doc/plasticscm-client-gui/changelog.gz`:
```diff
$ diff -u changelog-old changelog-new
--- changelog-old	2026-01-06 22:41:29.008786559 +0700
+++ changelog-new	2025-12-01 17:01:00.000000000 +0700
@@ -2,7 +2,7 @@

   * version number update by debtransform

- -- debtransform <build@opensuse.org>  Wed, 19 Nov 2025 12:25:25 +0000
+ -- debtransform <build@opensuse.org>  Mon, 01 Dec 2025 10:00:54 +0000

 plasticscm-client-gui (1) stable; urgency=low
```
So all you need to do is remove this file within a fixed-output derivation, so that we will have a stable hash. The `updateScript` also needs to updated to account for this. I'll try to address this soon.
