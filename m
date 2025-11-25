From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fetch stdio patch to fix systemd procfs interactions
Date: Tue, 25 Nov 2025 10:58:24 +0000
Message-ID: <464534.c3575040125@nixpkgs.nixlore.dev>
In-Reply-To: <464534@nixpkgs.nixlore.dev>
References: <464534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464534#issuecomment-3575040125
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> successfully built `pkgsMusl.systemd`.

Realistically you wouldn't see changes in build status, this is only runtime behavior where the kernel rejects certain procfs writes without this patch. You'd probably want to run `nixosTests.systemd-oomd` (oomd) or `nixosTests.tor` (has `PrivateUsers = true`) while setting `systemd.package = pkgs.pkgsMusl.systemd`
