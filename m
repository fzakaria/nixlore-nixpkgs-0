From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Thu, 30 Oct 2025 19:34:11 +0000
Message-ID: <455994.c3469751285@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3469751285
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's one is understandable. It can be reproduced simply by `{ } // (finalAttrs: { })`.

By the way, thank you for letting me know that people could wrap build helpers this way in their overlays. This means that we shouldn't rely on the `lib.functionArgs fetchgit` to exclude `fetchgit`-related arguments for `fetchFromGitHub`. (I once considered to do so when implementing #456226, but abandoned this idea before opening that PR.)
