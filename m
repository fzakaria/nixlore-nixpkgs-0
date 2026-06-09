From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 09 Jun 2026 17:42:12 +0000
Message-ID: <527809.c4662411988@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4662411988
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird, `nixpkgs-review` didn't complain, and I just tried cloning pineapplehunter's branch and built it after blanking out the hash:
```
error: hash mismatch in fixed-output derivation '/nix/store/aick8qkad5cg8nii9304xqgv3b9xm5nw-super-productivity-deps-18.9.1.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-xfLhEfVH/JyTXqfaZCtTYjaNdhQaX43TC7NYDZ8qJ8U=
```
```
git log -1
commit 437b054c0808a887aac27997f8c1f472cc988e5a (HEAD -> supprod-update)
Author: Shogo Takata <shogo-takata@st.go.tuat.ac.jp>
Date:   Thu Jun 4 09:06:25 2026 +0900

    super-productivity: 18.5.0 -> 18.9.1
    
    Upstream v18.8.0 added an ext-idle-notify helper for Wayland idle
    detection, built from electron/wayland-idle-helper/ with Rust. The
    helper is built separately as an inline rustPlatform.buildRustPackage
    derivation.
    Also updates the desktop entry to match upstream.
    
    Assisted-by: opencode deepseek-v4-flash-free

```
