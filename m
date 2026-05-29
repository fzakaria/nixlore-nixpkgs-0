From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Fri, 29 May 2026 16:26:40 +0000
Message-ID: <482821.c4577499285@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4577499285
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After doing some more research:
> 
> It seems that the `vsce-sign` tool is proprietary and not even source‐available, so checking how it verifies signatures is non‐trivial. I couldn’t find any public documentation on how it works, but I did find that the binary embeds 1266(!) unique root CA certificates – it looks like it might be Microsoft’s entire root CA store, or at least all the root code signing certificates. If it’s simply verifying against any of those it seems dubious whether there’s any benefit over the WebPKI TLS checking we already get, even with verification of VS Code updates themselves.
> 
> Using the `vsce-sign` tool from within the extension builds might not make sense regardless: the FOD hash already pins the exact contents of the extension. Verifying during update should be sufficient: even a malicious PR injecting a fake FOD hash would fail unless the CDN was compromised at the exact moment Hydra downloads it, and a malicious PR sadly has easier ways to do FOD injection attacks. Using it would also mean that VS Code extensions will not build without unfree packages being enabled, and therefore could not be built on Hydra (I don’t know whether they currently are or not, though); that could also be an issue if the same extension packages are shared with VSCodium (which, again, I don’t know if they are).

Without getting into exactly how vsce-sign actually works, which would be guesswork on my part, beyond what has been publicly documented, I will try to address the other concerns in these last comments.

Regarding unfree concerns etc; vscode itself is "unfree" and any extension signing support is only used when vsce-sign is available. In other words, this has provisions to allow vscodium to use extensions normally as it does already.

Regarding speculation as weather or not this provides any real additional security; I believe that this at the very least lets the vscode application verify signatures as the application normally would when installing extensions from the marketplace directly. Nixos has a hash element for the extension itself but the signature is the cannonical way to validate that the Marketplace has actually signed the package. This is different than just checking the packages marketplace metadata and getting a json result that claims that the package was signed. The latter is a filter the former is an actual signature by microsoft. 

I didn't validate how Microsoft has designed vsce-sign and I actually don't think that should be a concern of this PR. This PR just allows VSCode extension builds on Nixos to actually validate the extensions the same way the vscode application does. I don't think the package builder should skip things like this just because we have another hash that we think is as good as the built in application extension verification. If Nixos is going to skip this verification it seems like something that should be documented as intentional, so users are aware that this check is being bypassed.
