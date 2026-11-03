From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] electron_{43,44,45}: updates
Date: Tue, 03 Nov 2026 09:30:13 +0000
Message-ID: <581928.c6600036200@nixpkgs.nixlore.dev>
In-Reply-To: <581928@nixpkgs.nixlore.dev>
References: <581928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581928#issuecomment-6600036200
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron_44 builds fine on my aarch64-linux. Looks like https://github.com/NixOS/nixpkgs/pull/578912#issuecomment-6543580744 to me. TL;DR
```
# hack workaround for https://issues.chromium.org/issues/576745302
systemd.services.nix-daemon.serviceConfig.Environment = "NIX_CURL_FLAGS=--header=Cookie:gi=0";
systemd.services."nix-daemon@".serviceConfig.Environment = "NIX_CURL_FLAGS=--header=Cookie:gi=0";
```
