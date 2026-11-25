From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage-ui: init at 0.14.0
Date: Wed, 25 Nov 2026 14:41:59 +0000
Message-ID: <580190.c7165677901@nixpkgs.nixlore.dev>
In-Reply-To: <580190@nixpkgs.nixlore.dev>
References: <580190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580190#issuecomment-7165677901
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run garage-ui (from my own package so far) with Garage 2.5, behind OIDC login against Pocket ID. Here is how the two compare, from reading both code bases (garage-webadmin 0.2.2, garage-ui 0.14.0):

| | garage-webadmin (official) | garage-ui |
|---|---|---|
| Garage versions | 2.6.0+ bundled, admin API v2 | 1.1+ and 2.x (see below for v3) |
| Deployment | embedded in Garage (`webadmin` build feature, `/ui/` on the admin port) or static files | separate service |
| Login | admin API token | none, password, admin token or OIDC |
| Per-user permissions | scoped admin tokens | OIDC teams per bucket prefix (enforced in the UI only) |
| Buckets, access keys, key permissions | yes | yes |
| Quotas, website hosting | yes | yes |
| Bucket aliases, CORS rules | yes | no |
| Admin token management | yes | no |
| Cluster layout | view and edit | view only |
| Workers, repairs, metadata snapshots | yes | no |
| Object browser (upload, download, delete, preview, search) | no ("for now", per its README) | yes |
| License | AGPL-3.0 | MIT |

For me, both the OIDC login and the object browser matter, so I currently see the two as complementing each other, and both as useful. That may shift in favour of garage-webadmin in the future.

Note that the web admin already ships with Garage 2.6.0, not only the v3 RC, although the update in #592639 doesn't enable it yet.

One caveat: v3.0.0-beta1 changes `websiteAccess` in the bucket info response from a boolean to an object, and garage-ui 0.14.0 still decodes a boolean. So I expect its bucket pages to break on v3 until upstream adapts (from reading the code, not tested).

Whether that is enough to carry it in nixpkgs is of course up to you.
