From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-11-02
Date: Tue, 11 Nov 2025 07:59:07 +0000
Message-ID: <457894.c3515426686@nixpkgs.nixlore.dev>
In-Reply-To: <457894@nixpkgs.nixlore.dev>
References: <457894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457894#issuecomment-3515426686
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] texlive is broken on all platforms
  reproducer: e.g. try building `texliveMinimal`, getting log like
  https://hydra.nixos.org/build/312411403/nixlog/59/tail
  
  > texlive/share links to the texlive-doc output now and therefore texlive/share/something can't be created
  
  maintainers: @veprbl
  Lots of packages are affected; it's just less visible in nix-review-reports, because it happens for derivations with various `.name` values.
  https://github.com/NixOS/nixpkgs/pull/460639
