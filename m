From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Wed, 01 Jul 2026 12:27:57 +0000
Message-ID: <505348.c4854784706@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4854784706
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, welcome to nixpkgs! Few things to note: Per the pkgs/REAMDME.md, new packages should meet some base guidelines, particularly that they should have a reasonable expectation of being long lasting, and haven at least a few expected users. I'm not sure that your project meets this yet. However, you can provide a `package.nix`/flake in your project to make it easy for people to use it in their configurations.
> 
> On the technical side:
> 
> * `strictDeps` should also be enabled for new packages (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
>   
>   * As a result of this you'll have to move the stuff in `nativeBuildInputs` to `buildInputs`
> * Rather than wrapping the program with its runtime dependencies, they should be put in `nativeBuildInputs`

Thanks so much for taking the time to review this, and for the friendly welcome!

 I've pushed changes for the technical notes:

- strictDeps: added `strictDeps = true` explicitly. It was already in effect via `__structuredAttrs = true` though, the build comes out byte-identical
- Runtime deps: I've kept tmux/fzf/zoxide as a makeWrapper PATH wrap. smux is a thin layer that shells out to those three at runtime, so they need to be on the wrapped binary's PATH, nativeBuildInputs would only expose them during the build. Glad to adjust if you had a different pattern in mind, though!

On the bigger question of fit: that's a fair call, and I appreciate the candor. smux is genuinely early and has no user base yet. As you point out, the repo already ships a flake.nix/package.nix, so it's usable directly today. I'm happy to leave this open at low priority and revisit once it's grown a real user base, rather than taking up reviewer time before it's earned its place, and no worries at all if you'd prefer to close it for now.

Thanks again for the guidance!
