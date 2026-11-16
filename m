From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.grpcio: link vendored roots.pem to cacert
Date: Mon, 16 Nov 2026 20:19:26 +0000
Message-ID: <576514.c6928130704@nixpkgs.nixlore.dev>
In-Reply-To: <576514@nixpkgs.nixlore.dev>
References: <576514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576514#issuecomment-6928130704
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That callback comes before the system roots in gRPC core ... Link the vendored file to the cacert bundle.

This seems like the wrong fix for nixpkgs. If another eMudhra incident happens, the package would would then trust the revoked certificate even if the system was properly updated (ex. with `security.pki.caCertificateBlacklist`). Shouldn't the callback just be skipped?
