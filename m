From: "CristianCapsuna" <CristianCapsuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sun, 05 Apr 2026 14:58:56 +0000
Message-ID: <506671.c4189016885@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#issuecomment-4189016885
X-GitHub-Login: CristianCapsuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the bin package though I would make the following observations:
- most importantly, I believe the bin package is fragile. It seems to use elf patching, which is documented in my package to likely break the Bun SEA binary by pushing the offset of the claude code bytecode to a different position than it is expected to be in. My approach leaved the binary unchanged and wraps the file with makeWrapper that uses the Nix linker which overwrites the interpreter path at runtime.
- secondly the bin package is not reproducible because it always uses the latest version of the package published. My package has a version specified that can be frozen when a release is done and then updated via the update.sh file by the repo bot.
