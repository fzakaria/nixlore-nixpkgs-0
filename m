From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 12:58:58 +0000
Message-ID: <559623.c5570993602@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5570993602
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I implemented the framework-argument fix in `muse_deps/recipes/wxwidgets/meta.cmake` and pushed it as part of the single squashed commit `c85a9046502a`. The patch rejoins each `-framework;NAME` pair into one CMake link item after argument splitting. A before/after smoke check using the actual recipe reproduced `-lIOKit`/`-lCarbon` and confirmed the corrected `-framework IOKit -framework Carbon` output. The Linux package build and version smoke passed; native Darwin linking is still unverified. Please compare this with the fix you are testing.
