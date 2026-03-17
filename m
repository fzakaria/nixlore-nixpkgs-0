From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Tue, 17 Mar 2026 06:23:51 +0000
Message-ID: <497015.c4072675621@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4072675621
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a follow-up commit to backport upstream aider commit `38716cc5a2621499c50454aa77ee379aa2b0c590` into `pkgs/by-name/ai/aider-chat/package.nix` (adds `PermissionDeniedError` handling in exceptions).

This addresses the `aider-chat` test failures triggered by `litellm` 1.81.14 (`PermissionDeniedError ... not in aider's exceptions list`).

Re-ran targeted review on `x86_64-linux`:
`nixpkgs-review --package aider-chat --package aider-chat-full`
Result: ✅ `aider-chat`, `aider-chat.dist`, `aider-chat-full`, `aider-chat-full.dist` all build.
