From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql16Packages.pgvecto-rs with gcc.arch set
Date: Sat, 16 Aug 2025 04:20:43 +0000
Message-ID: <433251.c3193371360@nixpkgs.nixlore.dev>
In-Reply-To: <433251@nixpkgs.nixlore.dev>
References: <433251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433251#issuecomment-3193371360
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am just building the package from `postgresql16Packages.pgvecto-rs` with nixpkgs loaded with `gcc.arch = alderlake`. Here is a snippet that should get you going with my exact build. Most of the alderlake dependencies should be on my sub for you too

```bash
nix build \
  'git+https://git.pleunetowne.com/mitchpleune/nixflakes.git?rev=07e0e5278f4e6219cbf917f3325e385a54e219b5#alderlake.postgresql16Packages.pgvecto-rs' \
  --option system-features "kvm big-parallel nixos-test gccarch-alderlake" \
  --option substituters "https://nix.pleunetowne.com/?trusted=1"
```

If the switch to vectorchord comes eventually, I really won't be worrying about this. Adding gcc.arch to my config is mostly just for fun anyways...
