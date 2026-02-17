From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: networkmanager
Date: Tue, 17 Feb 2026 18:25:51 +0000
Message-ID: <491458.c3916420209@nixpkgs.nixlore.dev>
In-Reply-To: <491458@nixpkgs.nixlore.dev>
References: <491458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491458#issuecomment-3916420209
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like adding `"-Dman=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"` to `mesonFlags`, by analogy to `-Ddocs=...`, solves the problem?  Is that the right thing to do?
