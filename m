From: "kornholi" <kornholi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundationdb: use ld.bfd over ld.gold on Linux
Date: Thu, 03 Dec 2026 09:32:32 +0000
Message-ID: <596401.c7373824326@nixpkgs.nixlore.dev>
In-Reply-To: <596401@nixpkgs.nixlore.dev>
References: <596401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596401#issuecomment-7373824326
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a quick test, the actual link times don't appear to change much. However, this uncovered a silly issue we haven't noticed for a couple years. Due to how FDB passes through `USE_LD`, cmake 3.27, and the fact that gold claims temporary LTO outputs as a dependency, we've been re-linking everything in the install phase. This change fixes that and saves an hour if not more. Thanks!
