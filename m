From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Mon, 25 May 2026 16:29:06 +0000
Message-ID: <482821.c4535713483@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4535713483
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After doing some more research:

It seems that the `vsce-sign` tool is proprietary and not even source‐available, so checking how it verifies signatures is non‐trivial. I couldn’t find any public documentation on how it works, but I did find that the binary embeds 1266(!) unique root CA certificates – it looks like it might be Microsoft’s entire root CA store, or at least all the root code signing certificates. If it’s simply verifying against any of those it seems dubious whether there’s any benefit over the WebPKI TLS checking we already get, even with verification of VS Code updates themselves.

Using the `vsce-sign` tool from within the extension builds might not make sense regardless: the FOD hash already pins the exact contents of the extension. Verifying during update should be sufficient: even a malicious PR injecting a fake FOD hash would fail unless the CDN was compromised at the exact moment Hydra downloads it, and a malicious PR sadly has easier ways to do FOD injection attacks. Using it would also mean that VS Code extensions will not build without unfree packages being enabled, and therefore could not be built on Hydra (I don’t know whether they currently are or not, though); that could also be an issue if the same extension packages are shared with VSCodium (which, again, I don’t know if they are).
