From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.63.1 -> 1.0.0
Date: Thu, 14 May 2026 09:05:51 +0000
Message-ID: <519975.c4449276792@nixpkgs.nixlore.dev>
In-Reply-To: <519975@nixpkgs.nixlore.dev>
References: <519975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519975#issuecomment-4449276792
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master doesn't work because it only has the Rust 1.94.1 toolchain, and Pyrefly makes heavy use of if let guards in matches, which were stabilized in 1.95.0 (available in nixpkgs' staging channels).

It also requires a temporary patch to Cargo.lock because of a missing checksum. Hopefully this will go away with 1.1, as well as the need for unstable rustc features.
