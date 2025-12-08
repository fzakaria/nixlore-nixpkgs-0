From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Fix build with clang >= 21
Date: Mon, 08 Dec 2025 06:16:07 +0000
Message-ID: <468560.c3625171430@nixpkgs.nixlore.dev>
In-Reply-To: <468560@nixpkgs.nixlore.dev>
References: <468560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468560#issuecomment-3625171430
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. I narrowed it down to the fact that the presence or absence of an attribute was gated on evaluating stdenv.cc even a little bit. I think it's something in the splicing logic which is scanning the attributes of the derivation even if it's not gonna evaluate anything. Which like, yeah if you can't eval stdenv.cc you can't build perl, duh...
