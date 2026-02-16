From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.viaggiatreno-ha: init at 0.2.4
Date: Mon, 16 Feb 2026 17:50:26 +0000
Message-ID: <491098.c3909783325@nixpkgs.nixlore.dev>
In-Reply-To: <491098@nixpkgs.nixlore.dev>
References: <491098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491098#issuecomment-3909783325
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests use `aiohttp.test_utils.AioHTTPTestCase`, which starts a local TCP server during setup. This fails on darwin because the build sandbox blocks local networking. Tixed by adding `__darwinAllowLocalNetworking = true`.
