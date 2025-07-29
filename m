From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.esbenp.prettier-vscode: don't block local module
Date: Tue, 29 Jul 2025 13:04:59 +0000
Message-ID: <429239.c3132454566@nixpkgs.nixlore.dev>
In-Reply-To: <429239@nixpkgs.nixlore.dev>
References: <429239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429239#issuecomment-3132454566
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're right that this extension bundles its own version (like many other extensions) of Prettier, and in many environments, that might be sufficient. However, on NixOS, precompiled binaries included in extensions often don’t work out of the box because NixOS doesn't follow the standard FHS. That’s actually the main reason why we typically patch extensions to use binaries provided by Nix instead of the ones bundled upstream.
>
> The goal in `nixpkgs` is to ensure "things Just Work™" reproducibly and without relying on the system environment.

Yes, I understand that. However:

1. This extension does not come with any binaries. The bundled version of Prettier is entirely JavaScript, and thus has no dependency on the standard FHS.
2. As I mentioned previously, I've already tested this on NixOS to double-check that it still works without further configuration.

> If the extension works with its own binary and we don't need to override it for compatibility reasons, then this change might be unnecessary, but I seriously it.

I'm guessing this is a typo; just to clarify, do you mean you doubt that I'm correct that this works on NixOS?

> But if we do need to override it (because of NixOS's FHS constraints), we typically do so explicitly and **in an explicit and controlled way**.

Yes, I have no issue with that in general. However, even if this extension's bundled version of Prettier didn't work on NixOS and we did need to override it, I would contend that this way of overriding it is still incorrect, because it blocks the functionality of picking up workspace-local versions of Prettier. I would be totally fine with overriding it in a way that doesn't have that problem, e.g. by replacing the version of Prettier at the source and rebuilding/rebundling the extension like that, instead of editing `package.json` in a `postInstall` script.
