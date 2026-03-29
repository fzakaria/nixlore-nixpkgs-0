From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Sun, 29 Mar 2026 06:26:58 +0000
Message-ID: <504293.c4149548832@nixpkgs.nixlore.dev>
In-Reply-To: <504293@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#issuecomment-4149548832
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might be failing on getting Twitter Bootstrap & jQuery for `mod_invites` but doing that in the Makefile.

We actually have [two options](https://github.com/processone/ejabberd/blob/26.03/Makefile.in#L227-L231):

```bash
ifeq (, $(shell which npm))
  INSTALL_INVITES_DEPS=tools/dl_invites_page_deps.sh priv/mod_invites/static
else
  INSTALL_INVITES_DEPS=npm install
endif
```

If the deps get complicated, we can use something like `buildNpmPackages`. But for now that seemed like overengineering since there are only two deps. Patching `tools/dl_invites_page_deps.sh` seems more reasonable.
