From: "cavebatsofware" <cavebatsofware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Sat, 30 May 2026 19:25:19 +0000
Message-ID: <482821.c4584112915@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4584112915
X-GitHub-Login: cavebatsofware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec I have read your and @emilazy comments and questions a bit more closely, done some more detailed research on the process and testing with vscodium which confirmed that the concerns related to Hydra and vscodium user (depending on how they are configuring it) impacts are definitely valid. There is somewhat of an in-between option for doing this in the update script on the maintainer box, or on the user box. It seems like this should run on the maintainer box at update time and if a vscode user wants to run this verification locally (extension build) they can do so. 

EDIT: Vscodium users could also, if they wanted to, use the vscode signature verification IF they want to do it. They WOULD have to make the compromise of allowing unfree for that build process, but would not have to fully install vscode (aside from its build requirement) on their system to do so. Just noting that it is possible for vscodium users to use this but it comes with some tradeoffs for them if they are trying to run a fully FOSS install END EDIT. 

FOSS packages would then still work just fine with signatureHash set.

Regarding some of the other questions:
> Does the Marketplace host unsigned packages? We download directly from Microsoft's servers.
---
Yes, Marketplace does host unsigned packages. This can happen when a packages is in per-release or fails validation or virus scan and possible other reasons that I am not aware of. I created a gate here #522773 to prevent this on update but that doesn't actually validate the signature and depends on the json response from the MS server to be valid and not change in structure or meaning.

> Can you show an example where the Nix validation passes on an incorrect extension (from Marketplace) but the signature check catches it?
---
Same as the above reference: #522773 
Basically TLDR; what happened there is the vscode-extensions.anthropic.claude-code package was updated by the update script and merged into master but there was no valid signature and the json response showed that the version of that extension on master at that time had failed validation and was not listed on the Marketplace web interface or VSCode marketplace search.

## Updates:
Instead of running this verification automatically I have refactored it so it is manual and can be done at update time by the maintainer, or a dedicated CI that has verification and unfree support enabled. The existing CI tools should remain fully functional for FOSS extensions that have signatureHash enabled. Users or package maintainers (of unfree or FOSS packages) can enable signatureHash without forcing verification by letting users opt-in with config.vscodeExtensions.verifySignature and/or unfree packages can set verification on by default individually.

The improvement here is now the maintainer can easily validate all the different platform binaries signature at the same time without having to actually be on those platforms. This is just because running vsce-sign in various sig/archs works independent of build env arch. So all target platforms are verified in a single update as expected.
