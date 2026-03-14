From: "tanyesil" <tanyesil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.18.1 -> 1.19.2, fix 2 CVEs
Date: Sat, 14 Mar 2026 10:39:34 +0000
Message-ID: <499542.c4060256237@nixpkgs.nixlore.dev>
In-Reply-To: <499542@nixpkgs.nixlore.dev>
References: <499542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499542#issuecomment-4060256237
X-GitHub-Login: tanyesil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the piece of code that breaks the package
https://github.com/cryptomator/fuse-nio-adapter/compare/5.1.0...6.0.0

`Arrays.stream(LIB_PATHS).map(Path::of).filter(Files::exists).map(Path::toString).findAny().ifPresent(builder::setLibraryPath);
			var libPath = Arrays.stream(LIB_PATHS).map(Path::of).filter(Files::exists).map(Path::toString).findFirst().orElseThrow(() -> new IllegalStateException("No fuse library found at expected path"));
			builder.setLibraryPath(libPath);`

~~i am not sure how being unable to set the library path did not break things before they added the exception.~~
they just code in the list of known libfuse3.so paths for each major distro

https://github.com/cryptomator/fuse-nio-adapter/blob/develop/src/main/java/org/cryptomator/frontend/fuse/mount/LinuxFuseMountProvider.java

ideally the LinuxFuseMountProvider would not refer to any absolute directories right?
