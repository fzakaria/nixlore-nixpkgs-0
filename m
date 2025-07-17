From: "Verity-Freedom" <Verity-Freedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Portable dependencies?
Date: Thu, 17 Jul 2025 23:26:58 +0000
Message-ID: <425977.c3085822896@nixpkgs.nixlore.dev>
In-Reply-To: <425977@nixpkgs.nixlore.dev>
References: <425977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425977#issuecomment-3085822896
X-GitHub-Login: Verity-Freedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone wants to run it on NixOS directly without packaging it using patchelf, they can use `buildFHSEnv`.
> 
> The issue on NixOS is not LD_LIBRARY_PATH, which works and which is even used by NixOS for GPU drivers; the issue is the static `/lib/` path to the dynamic loader in the executable, `/lib/ld-linux-x86-64.so.2`. It is by the way possible to use a local copy with `./ld-linux-x86-64.so.2 ./program arg1 arg2`; I have used that trick long ago on… RedHat, probably, to avoid a full system upgrade across enough versions that the old linker was no longer enough for a new program.

Oh so its not possible to rewrite ld-linux-x86 using just LD_LIBRARY_PATH=.? Maybe its not NixOs problem after all?
