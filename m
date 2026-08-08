From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_bottles-unwrapped:_64.1_=E2=88=92>_65.4?=
Date: Sat, 08 Aug 2026 17:08:54 +0000
Message-ID: <549270.c5227164174@nixpkgs.nixlore.dev>
In-Reply-To: <549270@nixpkgs.nixlore.dev>
References: <549270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549270#issuecomment-5227164174
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more testing, I found out the issue with the snapshot window, it is a regression with newer versions of `libadwaita`, downgrading to `1.8.7` fix the issue.

I would rather not override `libadwaita` within Bottles to downgrade it's version, since it is [discouraged](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs) (unless this use-case is deemed acceptable).

If anyone wants to locally override it, it is trivial, just the `version` and `src.hash` attrs needs to be overridden, and it does compile rather quickly.
