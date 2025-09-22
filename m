From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Mon, 22 Sep 2025 13:56:18 +0000
Message-ID: <444420.c3319199406@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3319199406
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming there's no overlap with real packages, one way to determine in (say) `nixpkgs-vet` whether or not there's been a breaking change to the non-dependency-injected interface is to intersect the `pkgs` with the `functionArgs`, then subtract that from the `functionArgs`. What remains is the set of arguments which are part of the stable interface of the package, and can be warned on if changed.
