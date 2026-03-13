From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routersploit, python3Packages.threat9-test-bed: fixes
Date: Fri, 13 Mar 2026 18:11:08 +0000
Message-ID: <499454.c4057066595@nixpkgs.nixlore.dev>
In-Reply-To: <499454@nixpkgs.nixlore.dev>
References: <499454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499454#issuecomment-4057066595
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem is that there's still a reference to threat9-test-bed in the routersploit derivation. It doesn't cause an eval failure though, because it's in `nativeCheckInputs` and `doCheck = false`.

routersploit still builds, so maybe a compromise could be to disable threat9-test-bed for Python ≥3.14?
