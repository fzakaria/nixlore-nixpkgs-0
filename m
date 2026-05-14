From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prowlpy: 1.1.5 -> 2.0.0
Date: Thu, 14 May 2026 20:09:02 +0000
Message-ID: <518879.c4454325441@nixpkgs.nixlore.dev>
In-Reply-To: <518879@nixpkgs.nixlore.dev>
References: <518879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518879#issuecomment-4454325441
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so according to https://github.com/NixOS/nixpkgs/issues/394380, httpx cannot handle `SSL_CERT_FILE` being set to a non-existent path (`/no-cert-file.crt`) by stdenv.

Maybe a better solution would be to make the httpx setup hook unset `SSL_CERT_FILE` (or otherwise handle a non-existent `$SSL_CERT_FILE`) only if whatever the variable points to actually doesn't exist or is equal to `/no-cert-file.crt`, specifically.
