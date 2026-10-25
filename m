From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: 3.4.0 -> 4.1.2
Date: Sun, 25 Oct 2026 23:58:02 +0000
Message-ID: <579003.rc4373014472@nixpkgs.nixlore.dev>
In-Reply-To: <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
References: <579003@nixpkgs.nixlore.dev> <579003.patch.43cec18649a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579003#discussion_r4373014472
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich-public-proxy.nix b/nixos/tests/web-apps/immich-public-proxy.nix

non-blocking: we should extend the test to cover uploads:

- two specializations, one with upload enabled and one without
- the test boots into the read-only one, asserts there is no upload service, does the existing test script, then runs the switch to the upload-enabled specialization
- after the switch, it asserts the upload service is up and the healthcheck, then uploads a file to the Reproducible Moments album and asserts that an image was added to the album
