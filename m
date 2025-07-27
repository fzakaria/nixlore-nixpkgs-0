From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpdclient: fix cross compilation
Date: Sun, 27 Jul 2025 08:59:55 +0000
Message-ID: <428668.r3059421911@nixpkgs.nixlore.dev>
In-Reply-To: <428668@nixpkgs.nixlore.dev>
References: <428668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428668#pullrequestreview-3059421911
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer changing `mesonFlags = lib.optional finalAttrs.doCheck (lib.strings.mesonBool "test" true);` to `mesonFlags = [ (lib.mesonBool "test" finalAttrs.finalPackage.doCheck) ]`
