From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Thu, 29 Jan 2026 22:46:23 +0000
Message-ID: <483141.c3820808203@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3820808203
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok i believe this is fixed in https://github.com/NixOS/nixpkgs/pull/483141/commits/f49a46259de6db4ccbec900ac7f43bb38b4be944. @GaetanLepage would you mind taking another look? 

AFAICT the issue was that nix store paths for bash, python3, and others were ending up in the `xla.deps` output through the `local_*` rules. Differences in these hashes resulted in differences in `fetchAttrs.sha256`. Deleting the directories is sufficient to solve the problem since bazel will simply recreate them (or work around not having them?) at build time anyways. Not 100% sure this is the issue, but i suspect it.
