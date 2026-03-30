From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Mon, 30 Mar 2026 10:31:39 +0000
Message-ID: <504293.c4153956467@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#issuecomment-4153956467
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s one solution… doesn’t scale the best. Since they use SRIs, if we don’t have our versions in sync with upstream, we won’t know about breakage until runtime where we don’t match their hashes—which could mean a NixOS upgrade could make the invites not work entirely. Had they not included SRIs on the page, it would probably be fine/safe to be slightly out of sync on versions.

 I opened these upstream to see if they have any takes:

* https://github.com/processone/ejabberd/pull/4553
* https://github.com/processone/ejabberd/issues/4554
* https://github.com/processone/ejabberd/issues/4555

We could run the script in IFD perhaps to fetch (slow, but small deps) or use the npm Hooks (pulls in a massive, questionable toolchain just to fetch deps).

Additionally, since `mod_invites` can be disabled, I think they made the wrong choice _requiring_ these dependencies.
