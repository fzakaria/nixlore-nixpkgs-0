From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: trampoline allocation asserts on macOS 27 beta, breaking python "import ctypes"
Date: Tue, 14 Jul 2026 03:36:57 +0000
Message-ID: <541367.c4965154500@nixpkgs.nixlore.dev>
In-Reply-To: <541367@nixpkgs.nixlore.dev>
References: <541367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541367#issuecomment-4965154500
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I've observed this. I'm not sure there's too much we can do in the absence of a source release; IIRC the official libffi has its own problems on Darwin, but Randy would probably remember better than myself.

IIRC the upstream libffi doesn’t work with pyopenssl. I think there were also some issues with cffi, but those might not matter anymore due to our default deployment target.
 
> We could potentially stop stripping its headers and stubs from the SDK and let things link directly against the system's version.

I have limited enthusiasm for making sweeping changes until macOS 27 is out. Ideally, Apple will release an updated libffi when the source release drops.

Looking at the error, the assertion failing is https://github.com/apple-oss-distributions/libffi/blob/72e95a49029b75b2a0de094477f8410a32013c87/src/closures.c#L257-L258. Is there anything in the system log that would suggest why `dlopen` would fail when it didn’t before? It’s not even getting to the point where it loads the page.

Another thing to try would be to comment out https://github.com/NixOS/nixpkgs/blob/dcb7cc6ccf6ee98e28b4de13c108c50354c7bd29/pkgs/os-specific/darwin/by-name/li/libffi/package.nix#L34. That will result in our build using the system trampoline dylib. I’ve read that macOS 27 is stricter about some checks. Maybe the trampoline dylib isn’t being built right to pass those checks.
