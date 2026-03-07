From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow local networking when using iserv-proxy
Date: Sat, 07 Mar 2026 15:34:07 +0000
Message-ID: <497113.c4016716829@nixpkgs.nixlore.dev>
In-Reply-To: <497113@nixpkgs.nixlore.dev>
References: <497113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497113#issuecomment-4016716829
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you actually make `__darwinEnableLocalNetworking` a proper argument to generic builder? This would allow us to port the relevant parts of configuration-darwin to overrideCabal and avoid the pitfalls of mixing overrideAttrs and overrideCabal all together. `stdenv.hostPlatform.isDarwin && enableExternalInterpreter` could then be the default value.
