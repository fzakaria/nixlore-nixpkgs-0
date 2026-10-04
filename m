From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sun, 04 Oct 2026 13:39:07 +0000
Message-ID: <551713.rc4177887340@nixpkgs.nixlore.dev>
In-Reply-To: <551713.rc4174682355@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev> <551713.rc4174682355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4177887340
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
> @@ -0,0 +1,113 @@
> +# Electron rewrites bundled plugin manifests, so they need a writable copy.

I've prepared a smaller launcher using user tmpfiles: https://github.com/ooonea/nixpkgs/commit/b96e965530ee358969884a0151e6fa8012f4c700

It keeps one initialization lock and an inherited directory flock, so tmpfiles skips active resources. The old cache namespace is left untouched because its sidecar locks use a different protocol.

The package builds on x86_64-linux. Cold/warm, concurrent, interrupted-copy and cleanup-race tests pass; the actual Electron process retains the lock.

Prepared with LLM assistance; verified locally.
