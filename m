From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rectangle: build from source
Date: Mon, 13 Apr 2026 11:45:03 +0000
Message-ID: <509331.c4236115395@nixpkgs.nixlore.dev>
In-Reply-To: <509331@nixpkgs.nixlore.dev>
References: <509331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509331#issuecomment-4236115395
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viraptor It's not practical with current tooling
 
Rectangle uses a `.xcodeproj` (Xcode 15+), and its deps like MASShortcut and Sparkle are `XCRemoteSwiftPackageReference`s, there's no `Package.swift`, it's a pure Xcode project

`swift build` operates on `Package.swift`, which Rectangle doesn't have. Even if we wrote one, `swift build` can't compile storyboards, xibs, asset catalogs, or bundle `.app` packages, it's only for libraries and CLI tools

I'd say maybe the build process can be made more manageable with better helpers and abstractions tho
