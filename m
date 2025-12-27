From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] apple-sdk: drop `FamilyDisplayName`
Date: Sat, 27 Dec 2025 13:12:33 +0000
Message-ID: <472778.c3693969429@nixpkgs.nixlore.dev>
In-Reply-To: <472778@nixpkgs.nixlore.dev>
References: <472778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472778#issuecomment-3693969429
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, macOS 26 broke GNU Grep and other gnulib applications that run the langinfo-mt tests. gnulib assumes it’s thread-safe except on ‘broken’ platforms. Apple’s implementation changed, and now it’s not, which is allowed by POSIX (but now makes it ‘broken’).
