From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use llvmPackages_23
Date: Sun, 25 Oct 2026 22:09:27 +0000
Message-ID: <578990.c6404039918@nixpkgs.nixlore.dev>
In-Reply-To: <578990@nixpkgs.nixlore.dev>
References: <578990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578990#issuecomment-6404039918
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can try to take a closer look later, but given that this looks avx512-related from that error, is this the same failure that led to folks wanting #544495? i think the consensus then was we want to push the global llvm bump (then #524570, now #562683) through, but i don't know if that position has changed given that bump will be delayed (and won't make 26.11).

in principle it would suck to have to reseparate the default and rustc's, after work in the past to align them (#407738), though if it's just a temporary measure while we advance to a non-fucked llvm it might be okay. or if we want to just decide to always align with upstream that may also be fine; just probably worth tracing back closer why we decided to switch *away* from explicit specification.

(and i mean, I'm not opposed to becoming a maintainer or something, might as well get pings if we keep staring at rust stuff anyway)
