From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Mon, 25 May 2026 15:56:56 +0000
Message-ID: <482821.c4535551959@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4535551959
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I am not very knowledgeable about VS Code or our extensions infrastructure.)

Do I understand correctly that the keys are bundled in `vsce-sign` as included with VS Code?

In that case, this only provides any security guarantees over the current “downloading from Microsoft servers” if we can gain trust in the VS Code package itself beyond “downloading from Microsoft servers”, right? Otherwise the security reduces to the same TLS but with extra steps (admittedly only on every VS Code update rather than every extension update, but it seems like fundamentally the same MITM task to me).

So we’d need to verify updates to the VS Code package itself somehow for this to have a benefit. Is that possible? Are the VS Code packages themselves signed in a way that we could verify (e.g. with the previous version’s `vsce-sign`, or by checking in a long‐term key into Nixpkgs)?
