From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: fix Darwin build
Date: Sun, 21 Jun 2026 05:01:34 +0000
Message-ID: <533639.c4760964360@nixpkgs.nixlore.dev>
In-Reply-To: <533639@nixpkgs.nixlore.dev>
References: <533639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533639#issuecomment-4760964360
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure a such bypass can fix the building issue on macos? The unlinked/unimported targets in dependencies will be skipped to build by zig's build system. No matter emit the init or not, it shouldn't be built.

Another issue is that, the init function only defines these targets, which aren't used by ghostel. 
IMO, a such patch **ISN'T acceptable** because it breaks the upstream targets definitions even if the package can work and these targets aren't necessary.

A reasonable fix is what I mentioned in the issue that let zig in nixpkgs support swift/xcodebuild.
