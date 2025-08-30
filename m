From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: disable audit when cross-compiling from darwin
Date: Sat, 30 Aug 2025 22:19:04 +0000
Message-ID: <438635.c3239578514@nixpkgs.nixlore.dev>
In-Reply-To: <438635@nixpkgs.nixlore.dev>
References: <438635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438635#issuecomment-3239578514
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does systemd deal with this?

The `linux-pam` package includes `systemdLibs` (`systemdMinimal`) which disables `withAudit`.

> this fails, because linux headers are in buildInputs while this requires them on nativeBuildInputs (which doesn't work because linuxHeaders are unsupported on darwin...)

Exactly. See also issue https://github.com/linux-audit/audit-userspace/issues/315

Since `gen_tables` is supposed to execute at build time and it depends on linux headers, we can only build `audit` on the linux platform. So cross-compilation is broken without replacing codegen. The only thing we can do is disable audit when cross-compiling, or _maybe_ pre-generate the tables in the source tree (probably not worth the maintenance headache).
