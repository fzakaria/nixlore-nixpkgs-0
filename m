From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Mon, 12 Jan 2026 20:23:47 +0000
Message-ID: <431640.c3740349210@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3740349210
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that `pgbackrest stanza-create` is run in the timer, which means that the errors will occur until the first time the timer is run.

Well yes, but: When you create the stanza and start shipping WAL files *without* a base backup first... those WAL files are useless. You can't use them for recovery, because you have no base.

So does it really make sense to pretend like everything works?

(honest question, the answer might still be "yes, the one-shot service makes sense")
