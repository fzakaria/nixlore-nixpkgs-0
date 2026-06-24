From: "Celibistrial" <Celibistrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbfc-linux: 0.3.19 -> 0.5.2
Date: Wed, 24 Jun 2026 16:24:58 +0000
Message-ID: <533449.c4791452476@nixpkgs.nixlore.dev>
In-Reply-To: <533449@nixpkgs.nixlore.dev>
References: <533449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533449#issuecomment-4791452476
X-GitHub-Login: Celibistrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey man , please don't keep pinging. I do get notified I've just been busy

Changes look good.

On your acpi_call question: I don't think it needs to be a dependency. Per the upstream README (https://github.com/nbfc-linux/nbfc-linux/blob/main/README.md) nbfc just needs an Embedded Controller backend which can be ec_sys (preferred, needs ec_sys.write_support=1), acpi_ec, or the /dev/port fallback. acpi_call is only for the Lua acpi_call() feature in custom configs which is per-laptop and optional. (The Arch PKGBUILD listing it as a hard depend is just being conservative; my own config runs nbfc without it.) It's also hardware-dependent, so it belongs in the user's system config rather than the package:

Could be worth a line in meta.longDescription mentioning an EC backend is needed at runtime, but that's optional. A proper services.nbfc module would be a nice follow-up too.

One thing to confirm: versionCheckHook runs nbfc --version by default  just make sure that prints the version and exits 0 (set versionCheckProgramArg if the flag differs). CI will catch it either way.
