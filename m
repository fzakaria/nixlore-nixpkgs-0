From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: move qmodule.pri to $dev too
Date: Wed, 04 Feb 2026 12:46:52 +0000
Message-ID: <481338.c3847247973@nixpkgs.nixlore.dev>
In-Reply-To: <481338@nixpkgs.nixlore.dev>
References: <481338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481338#issuecomment-3847247973
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it likely needs to be patched to look in $dev

It looks into `QMAKEPATH` that we collect in `qtbase-setup-hook.sh`. For `qtbase` itself it could maybe work as-is but for all other modules `qmakePathHook` has to be in `envHostTargetHooks` to work properly. Also in `qt5` all .pri files go to `$dev` by virtue of `hooks/move-qt-dev-tools.sh`.
