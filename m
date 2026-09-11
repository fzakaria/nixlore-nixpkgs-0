From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Fri, 11 Sep 2026 14:26:07 +0000
Message-ID: <556047.c5635934993@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#issuecomment-5635934993
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zerobyte` failure explanation:

Same as `anytype`: Bun 1.4 defaults to isolated linker when installing `node_modules`. This change shifts `node_modules` shape and causes FOD hash mismatch. This is a true Bun behavior change but is harmless; the package can still build and function normally when the hash is updated. Opened issue #562299 for negotiation.
