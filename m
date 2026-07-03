From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add X-Real-Port to recommended proxy config
Date: Fri, 03 Jul 2026 16:02:19 +0000
Message-ID: <512309.c4877873886@nixpkgs.nixlore.dev>
In-Reply-To: <512309@nixpkgs.nixlore.dev>
References: <512309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512309#issuecomment-4877873886
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we should add some way to add nginx config to all locations? Because I couldn't figure out a way to do this right now, like a commonLocationConfig

You should be able to do this by redefining `options.services.nginx.virtualHosts` (and inside `locations`) as submodule and then add a `config`-block into the locations-submodule. Options are also mergeable, to some degree at least.

That being said, is X-Real-Port actually that widespread? X-Forwarded-For is e.g. a de-facto standard by now and I don't recall a single apoplication right now that used X-Real-Port.
