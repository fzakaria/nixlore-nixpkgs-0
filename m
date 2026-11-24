From: "lukasstevens" <lukasstevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Tue, 24 Nov 2026 13:24:32 +0000
Message-ID: <579996.c7132786578@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-7132786578
X-GitHub-Login: lukasstevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't replicate the above on my Darwin box, it works fine, but the linter passthru tests do fail
> 
> ```
> ### Missing Isabelle component: "/nix/store/xmi49mr4jnl6q76p87j68y19zw5s2pxx-isabelle-with-components-2026/share/Isabelle2026/Contents/Resources/contrib/isabelle-linter-2026-1.0.0"
> *** Unknown Isabelle tool: "lint"
> isabelle lint failed to report expected lint
> ```

My understanding is that this is because of an unfortunate interaction of the component mechanism with the Darwin release tarball of Isabelle: the `isabelle-linter` derivation copies its component to `contrib/` in the Darwin tarball, which is a symlink to `Contents/Resources/contrib`. The components mechanism then uses a symlinkJoin to assemble all the components; however, it will skip the `contrib/` directory as it is a symlink (you will see a warning).
