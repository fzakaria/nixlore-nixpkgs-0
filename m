From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-public-proxy: 1.11.5 -> 1.12.1
Date: Thu, 31 Jul 2025 05:33:00 +0000
Message-ID: <427330.c3138612816@nixpkgs.nixlore.dev>
In-Reply-To: <427330@nixpkgs.nixlore.dev>
References: <427330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427330#issuecomment-3138612816
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some experimentation. This is just for the `og:image` property, so it's not a breaking change, and the old behavior is still present as a fallback if `PUBLIC_BASE_URL` isn't in the env and `publicBaseUrl` wasn't sent as a header. However, a setup behind a reverse proxy that terminates TLS will result in the `og:image` having an HTTP scheme. I *think* this is harmless if the proxy redirects HTTP to HTTPS, but we should consider introducing a `publicBaseUrl` setting. Otherwise users will have to patch the systemd service themselves.
