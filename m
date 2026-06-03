From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python pysdl3: import attempts to write to nix store and the import is very slow
Date: Wed, 03 Jun 2026 16:18:18 +0000
Message-ID: <527580.c4614487186@nixpkgs.nixlore.dev>
In-Reply-To: <527580@nixpkgs.nixlore.dev>
References: <527580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527580#issuecomment-4614487186
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auto-updating by default behavior of pysdl3 is not a nice feature, honestly 😔
I think the pysdl3 maintainer should just freeze versions and package the platform specific SDL shared objects right in the git repo, by default, then nobody has to worry about ABI mismatch, doc fetching, etc. And then all we have to do on nix is `autopatchelf` it (or make sure to override with correct the nixpkgs SDL shared object, which actually seems more finicky if the ABI slightly changes in any way).
