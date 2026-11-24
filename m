From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Tue, 24 Nov 2026 13:27:34 +0000
Message-ID: <579996.c7132858922@nixpkgs.nixlore.dev>
In-Reply-To: <579996@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#issuecomment-7132858922
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can't replicate the above on my Darwin box, it works fine, but the linter passthru tests do fail
> > ```
> > ### Missing Isabelle component: "/nix/store/xmi49mr4jnl6q76p87j68y19zw5s2pxx-isabelle-with-components-2026/share/Isabelle2026/Contents/Resources/contrib/isabelle-linter-2026-1.0.0"
> > *** Unknown Isabelle tool: "lint"
> > isabelle lint failed to report expected lint
> > ```
> 
> My understanding is that this is because of an unfortunate interaction of the component mechanism with the Darwin release tarball of Isabelle: in the tarball, `contrib/` is a symlink to `Contents/Resources/contrib` and the `isabelle-linter` derivation copies the component to `contrib/`. The components mechanism then uses a symlinkJoin to assemble all the components; however, it will skip the `contrib/` directory as it is a symlink (you will see a warning).

My mistake for not replying here; I got this sorted and opened a PR against their branch :)

https://github.com/jvanbruegge/nixpkgs/pull/2
