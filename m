From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Sat, 15 Aug 2026 18:39:30 +0000
Message-ID: <470684.c5303675861@nixpkgs.nixlore.dev>
In-Reply-To: <470684@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#issuecomment-5303675861
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for applying my suggestions @prauscher. I have checked package and looks like you missed to update `hash` in `fetchFromGitHub` after changing tag. You need to set hash to empty, rebuild package and then set it to one from the evaluation error. Regarding `doInstallCheck`, I have tried to build package with it once again set to true and looks like today it's not failing, however the nixpkgs docs tell that it executes by default `make installcheck`. 
https://github.com/NixOS/nixpkgs/blob/ac2aa7188f3f2e755bb174e34180ed8e6bac3a71/doc/stdenv/stdenv.chapter.md?plain=1#L1090-L1095
I have checked inside `rtl-wmbus` Makefile and it doesn't contain that target so I think it's safe to remove that code line completely (if it's removed then it's disabled by default per docs). The last thing that I would change is to move git tag into package `version` variable, remove `rec`, and then use [`finalAttrs`](https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fixed-point-arguments.chapter.md#fixed-point-arguments-of-build-helpers-chap-build-helpers-finalattrs) pattern to reference it in other places.
