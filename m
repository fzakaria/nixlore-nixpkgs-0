From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_opencloud_3.7.0_=E2=86=92_4.1.0?=
Date: Wed, 25 Feb 2026 10:21:17 +0000
Message-ID: <480792.c3958241394@nixpkgs.nixlore.dev>
In-Reply-To: <480792@nixpkgs.nixlore.dev>
References: <480792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480792#issuecomment-3958241394
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing their lifecycle policy, the module should default to the production release (4.0.3 as of now) to avoid being stuck on an insecure version shortly after a NixOS release. New major production releases are released every six months, so that fits nicely with our release schedule.

The rolling release package should always receive backports to stable for security reasons. The forgejo packages (`forgejo` and `forgejo-lts`, the forgejo module defaulting to `forgejo-lts`) also follow this policy of always backporting breaking changes to the forgejo package but remaining on the same major version of forgejo-lts.

We could similarly have two packages `opencloud` and `opencloud-production` (intentionally not called `-lts` because according to <https://docs.opencloud.eu/docs/admin/resources/lifecycle/> that's a different thing) and then users can opt into the rolling release by setting the module's package to opencloud.
