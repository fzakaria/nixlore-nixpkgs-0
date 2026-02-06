From: "z1-0" <z1-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dms-greeter: inherit package defaults from dms-shell
Date: Fri, 06 Feb 2026 20:56:38 +0000
Message-ID: <487733.c3862532655@nixpkgs.nixlore.dev>
In-Reply-To: <487733@nixpkgs.nixlore.dev>
References: <487733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487733#issuecomment-3862532655
X-GitHub-Login: z1-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I think the root cause of these issues is likely a version mismatch between greeter and dms — specifically, the dms-cli that the greeter provides to the compositor environment doesn't match the dms version in dms.services.

https://github.com/AvengeMedia/DankMaterialShell/issues/1372
https://github.com/AvengeMedia/DankMaterialShell/issues/1153

If a user is running both dms-shell + dms-greeter and has configured both nixosModule and hmModule, it's easy to miss updating one of them, making issues pretty hard to track down.
