From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Tue, 28 Jul 2026 15:05:08 +0000
Message-ID: <541907.c5105887645@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5105887645
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah blender is [looking for `${OCLOC_INSTALL_DIR}/bin/ocloc` specifically](https://github.com/blender/blender/blob/fae91bee18b6d950b4f3040d7191acb659ecd6df/intern/cycles/cmake/external_libs.cmake#L156). I don't have a chance to test it for the next week FYI, so this PR will have to pause for a bit.

But I don't think we should override `intel-compute-runtime` in any case, as that's an entire build just for one filename change; I'd rather just patch blender's cmake files as needed, or at worst just have `intel-compute-runtime` create an unversioned symlink
