From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: switch to finalAttrs.contents and appimageTools.wrapType2
Date: Mon, 23 Nov 2026 16:15:45 +0000
Message-ID: <591353.c7106860767@nixpkgs.nixlore.dev>
In-Reply-To: <591353@nixpkgs.nixlore.dev>
References: <591353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591353#issuecomment-7106860767
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah good point, I missed that, I only diffed the derivation with `nix-diff`; we should probably remove the `fastmail-desktop` binary. `meta.mainProgram` & the .desktop file already point to our electron wrapper.

Edit: I actually don't know what we gain from wrapType2 over stdenv.mkDerivation other than it creating a FHS (which shouldnt be needed?) and it setting `sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]` for us...
