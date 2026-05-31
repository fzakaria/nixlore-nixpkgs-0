From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniux: 0.10.0 -> 0.12.0
Date: Sun, 31 May 2026 06:41:42 +0000
Message-ID: <525531.c4585958241@nixpkgs.nixlore.dev>
In-Reply-To: <525531@nixpkgs.nixlore.dev>
References: <525531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525531#issuecomment-4585958241
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream maintainer here.

The idea for using bind mounting a fresh tmpfs under `/tmp` is to avoid accidential leaks, such as Chromium processes making use of IPC primitives stored inside `/tmp` to attach to each other.

I have personally not heard about the temp dir override, I assume it is necessary because the Nix builder uses a custom temp directory outside of `/tmp`?
