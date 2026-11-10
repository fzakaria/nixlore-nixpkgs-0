From: "Scarletto" <Scarletto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `permittedInsecureDependencies`: a package-scoped version of `permittedInsecurePackages`
Date: Tue, 10 Nov 2026 10:03:40 +0000
Message-ID: <579749.c6764501530@nixpkgs.nixlore.dev>
In-Reply-To: <579749@nixpkgs.nixlore.dev>
References: <579749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579749#issuecomment-6764501530
X-GitHub-Login: Scarletto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same problem when the system build failed with zotero requiring firefox ESR. Hope this get fixed soon.

Hiya, just to clarify; when it comes to getting your build to stop failing, the current solution is just to allow Firefox ESR 140.17 using `permittedInsecurePackages`, for example like so:
```
nixpkgs.config.permittedInsecurePackages = [ "firefox-esr-140-bin-unwrapped-140.17.0esr" ];
```
This will also enable the use of Firefox ESR 140.17 as a dependency to Zotero. 

This issue is about how `permittedInsecurePackages` enables insecure packages system-wide; using the command above will also allow other packages to use Firefox ESR 140.17, even when this is not desired. This issue proposes a solution to that scope problem. It will not affect any build issues.
