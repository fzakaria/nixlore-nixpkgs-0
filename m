From: "KevinEdry" <KevinEdry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beads: init at 0.27.2
Date: Mon, 15 Dec 2025 19:45:18 +0000
Message-ID: <464143.c3657314259@nixpkgs.nixlore.dev>
In-Reply-To: <464143@nixpkgs.nixlore.dev>
References: <464143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464143#issuecomment-3657314259
X-GitHub-Login: KevinEdry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Aleksanaa, I have a question about your comment regarding `writableTmpDirAsHomeHook`. You mentioned adding it to `nativeInstallCheckInputs`, but the `export HOME=$(mktemp -d)` was in `preCheck` which runs during the check phase, not the install check phase.

Should I add `writableTmpDirAsHomeHook` to `nativeCheckInputs` instead (for the Go tests), or is `nativeInstallCheckInputs` correct because only the `versionCheckHook` needs a writable HOME?

Thanks for clarifying!
