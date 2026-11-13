From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use home as the desktop backend working directory
Date: Fri, 13 Nov 2026 17:27:46 +0000
Message-ID: <575673.c6860150124@nixpkgs.nixlore.dev>
In-Reply-To: <575673@nixpkgs.nixlore.dev>
References: <575673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575673#issuecomment-6860150124
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I'm not sure if this is a good approach overall. As the upstream repository adds more and more features, many of them will have different behavior based on `app.isPackaged` and we'll have to patch those call sites as well, which becomes messy over time.

In my own repository where I build t3code continuously (https://github.com/limwa/nix-t3code), I ended up using `ELECTRON_FORCE_IS_PACKAGED=true` (https://github.com/limwa/nix-t3code/blob/8488aad1dc7ceaadf4fef10786214bf010c92bc2/packages/t3code/unwrapped.nix#L214). It makes `app.isPackaged` always return `true`, and changes the behavior to be much closer to the official releases. However, it also expects `app.resourcesPath` to be the ASAR shipped by `electron-builder`.

To fix that, I added a patch (https://github.com/limwa/nix-t3code/blob/8488aad1dc7ceaadf4fef10786214bf010c92bc2/packages/t3code/patches/desktop-resources-path.patch) that allows setting the `resourcesPath` via environment variables and it's been working great so far.

If you're interested in having this in nixpkgs @iamanaws @qweered , I can open a PR.
