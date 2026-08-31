From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Mon, 31 Aug 2026 03:10:37 +0000
Message-ID: <555814.c5473210688@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-5473210688
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restructured per this thread: `t3code-cli` (server/CLI, desktop workspace skipped at build time) + `t3code-desktop` (Electron app, unchanged behavior), with `t3code` kept as a `lib.warn` shim resolving to `t3code-cli` — so existing `pkgs.t3code` configs keep working with a pointer to the new attr rather than silently losing the launcher. No aliases file needed since the name stays in by-name.
