From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pam: enable lastlog2 import service if any pam service uses lastlog
Date: Mon, 11 Aug 2025 08:36:02 +0000
Message-ID: <432567.c3173765766@nixpkgs.nixlore.dev>
In-Reply-To: <432567@nixpkgs.nixlore.dev>
References: <432567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432567#issuecomment-3173765766
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While writing a test for the `lastlog2-import.service`, i noticed the `ExecPostStart` was broken. The service *loaded* successfully, but it never actually *ran* due to the condition in https://github.com/util-linux/util-linux/blob/ec46779106a2573082b14dfda679471a42dcba97/misc-utils/lastlog2-import.service.in#L5.

This is fixed in a drop-in now, i will draft a PR to the next staging to fix it in `util-linux` instead. Rebuilding `util-linux` now is likely too expensive, and it can be fixed with basically no rebuilds so that is the route i went with.

Now the lastlog importer gets enabled whenever anything uses lastlog, and it actually works.
