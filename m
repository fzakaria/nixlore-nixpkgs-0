From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nextpnr
Date: Mon, 01 Sep 2025 20:41:39 +0000
Message-ID: <439087.c3243228112@nixpkgs.nixlore.dev>
In-Reply-To: <439087@nixpkgs.nixlore.dev>
References: <439087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439087#issuecomment-3243228112
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nextpnr was broken by commit 503975f. Which updated the apycula package to from version 0.18 to 0.21, which seems incompatible with the latest nextpnr release.

Actually fixing this problem appears to require a new release of nextpnr, which will hopefully come soon (https://github.com/YosysHQ/nextpnr/issues/1546)
But in the meantime we could revert  503975f, as nextpnr and glasgow appear to be the only packages depending on apycula, at the risk of breaking external users of the package
