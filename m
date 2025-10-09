From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvc4: fix build with CMake 4
Date: Thu, 09 Oct 2025 14:07:19 +0000
Message-ID: <450288.c3386046166@nixpkgs.nixlore.dev>
In-Reply-To: <450288@nixpkgs.nixlore.dev>
References: <450288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450288#issuecomment-3386046166
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this CMake 4 fix. I've been working on similar fixes across nixpkgs and wanted to share a suggestion:

**Use a patch file instead of postPatch**: As discussed in #445447, the approach with `substituteInPlace` in postPatch has a downside. If/when the fix is merged upstream and we update the version, the substitution will continue to work silently even after upstream fixes it, causing us to carry unnecessary delta forever. A patch file approach means when it no longer applies we get a trigger to remove it. See examples in #450222, #450277, or #450286.

**Try upstreaming first**: It would be better to try upstreaming this fix to https://github.com/cvc4/cvc4 before merging this PR. This issue is affecting NixOS users now and will likely impact other distributions as they upgrade to CMake 4.x.
