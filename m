From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smux: init at 0.3.1
Date: Wed, 01 Jul 2026 04:21:56 +0000
Message-ID: <505348.c4850225883@nixpkgs.nixlore.dev>
In-Reply-To: <505348@nixpkgs.nixlore.dev>
References: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348#issuecomment-4850225883
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, welcome to nixpkgs! Few things to note:
Per the pkgs/REAMDME.md, new packages should meet some base guidelines, particularly that they should have a reasonable expectation of being long lasting, and haven at least a few expected users. I'm not sure that your project meets this yet. However, you can provide a `package.nix`/flake in your project to make it easy for people to use it in their configurations.

On the technical side:
- `strictDeps` should also be enabled for new packages (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
    - As a result of this you'll have to move the stuff in `nativeBuildInputs` to `buildInputs`
- Rather than wrapping the program with its runtime dependencies, they should be put in `nativeBuildInputs`
