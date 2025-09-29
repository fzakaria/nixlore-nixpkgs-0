From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Mon, 29 Sep 2025 21:01:57 +0000
Message-ID: <445298.c3349044324@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3349044324
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what's happening is the dynamic linker is trying to link the QT library needed by `Plots`, and it's finding an incompatible version on your `LD_LIBRARY_PATH` that it's trying to use. Can you try with a blank or trimmed-down `LD_LIBRARY_PATH`?
